"""Renderer protocol + subprocess-backed implementation shared by all backends.

Deviation from plan (logged in DECISIONS.md): instead of separate compile()/render() calls,
render() compiles once and renders all time values in one round trip; compile failures are
returned as status="compile_error" with the driver log. Status values:
ok | compile_error | timeout | crash.
"""
from __future__ import annotations

import base64
import json
import os
import queue
import subprocess
import threading
import time
from dataclasses import dataclass

import numpy as np

from sdiv import config


@dataclass(frozen=True)
class RenderResult:
    status: str
    log: str
    frames: tuple[np.ndarray, ...]  # uint8 HxWx4, top row first, alpha forced to 255
    nan: tuple[int, ...] | None  # NaN pixel count per t from the float pass; None = not measured
    inf: tuple[int, ...] | None
    seconds: float


class WorkerRenderer:
    """Talks JSON lines to a worker process; kills and restarts it on timeout/crash."""

    def __init__(self, name: str, cmd: list[str], wrap_kind: str, env: dict | None = None,
                 wrap_version: str = "v1"):
        self.name, self.cmd, self.wrap_kind, self.env = name, cmd, wrap_kind, env
        self.wrap_version = wrap_version
        self.renderer_string = ""
        self._start()

    def _start(self) -> None:
        self.proc = subprocess.Popen(
            self.cmd, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
            text=True, encoding="utf-8", bufsize=1, env=self.env)
        self.q: queue.Queue[str] = queue.Queue()
        threading.Thread(target=self._pump, args=(self.proc, self.q), daemon=True).start()
        try:
            ready = self.q.get(timeout=120)
            self.renderer_string = json.loads(ready)["renderer"]
        except (queue.Empty, ValueError, KeyError) as e:
            self.close()  # never leave a half-started worker behind
            raise RuntimeError(f"{self.name}: worker failed to start ({e!r})") from e

    @staticmethod
    def _pump(proc: subprocess.Popen, q: queue.Queue) -> None:
        for line in proc.stdout:  # type: ignore[union-attr]
            q.put(line)
        q.put("")  # EOF sentinel

    def _restart(self) -> None:
        self.close()
        self._start()

    def render(self, code: str, times: tuple[float, ...] = config.TIMES,
               size: tuple[int, int] = config.SIZE,
               timeout_s: float = config.RENDER_TIMEOUT_S) -> RenderResult:
        from sdiv.wrap import wrap

        req = {"src": wrap(code, self.wrap_kind, self.wrap_version), "times": list(times), "size": list(size)}
        t0 = time.time()
        try:
            self.proc.stdin.write(json.dumps(req) + "\n")  # type: ignore[union-attr]
            self.proc.stdin.flush()  # type: ignore[union-attr]
            line = self.q.get(timeout=timeout_s)
        except queue.Empty:
            self._restart()
            return RenderResult("timeout", f"exceeded {timeout_s}s", (), None, None, time.time() - t0)
        except OSError as e:
            line = ""
            err = repr(e)
        else:
            err = "worker exited"
        dt = time.time() - t0
        if not line:
            self._restart()
            return RenderResult("crash", err, (), None, None, dt)
        try:
            resp = json.loads(line)
        except ValueError:  # stray non-protocol stdout line (e.g. a driver message)
            self._restart()
            return RenderResult("crash", f"bad worker output: {line[:200]!r}", (), None, None, dt)
        if not resp["ok"]:
            log = resp.get("log", "")
            status = "crash" if log.startswith(("worker_error", "context_lost")) else "compile_error"
            if log == "context_lost":
                self._restart()
            return RenderResult(status, log, (), None, None, dt)
        w, h = size
        frames = tuple(_decode(f, w, h) for f in resp["frames"])
        nan = tuple(resp["nan"]) if resp.get("nan") is not None else None
        inf = tuple(resp["inf"]) if resp.get("inf") is not None else None
        return RenderResult("ok", "", frames, nan, inf, dt)

    def close(self) -> None:
        if self.proc.poll() is None:
            if os.name == "nt":  # kill() only ends the direct child; take the browser tree too
                subprocess.run(["taskkill", "/T", "/F", "/PID", str(self.proc.pid)],
                               capture_output=True, check=False)
            else:
                self.proc.kill()
            self.proc.wait(timeout=30)


def _decode(b64: str, w: int, h: int) -> np.ndarray:
    img = np.frombuffer(base64.b64decode(b64), np.uint8).reshape(h, w, 4).copy()
    img[..., 3] = 255
    return img
