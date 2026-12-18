"""Backend registry. Backend ids:
  A      native GL via moderngl on Windows (driver picks the Intel UHD iGPU on this laptop)
  B      Mesa llvmpipe via moderngl inside WSL2 (software)
  C-sw   Chromium WebGL2, ANGLE -> SwiftShader (software)
  C-gpu  Chromium WebGL2, ANGLE -> D3D11 on NVIDIA RTX 4050
"""
from __future__ import annotations

import os
import sys
from functools import cache
from pathlib import Path

from sdiv.render.base import RenderResult, WorkerRenderer

HERE = Path(__file__).resolve().parent
WSL_DISTRO = "Ubuntu-22.04"
ALL_BACKENDS = ("A", "B", "C-sw", "C-gpu")
__all__ = ["ALL_BACKENDS", "RenderResult", "WorkerRenderer", "available_backends", "get_renderer"]


def _wsl_path(p: Path) -> str:
    s = str(p).replace("\\", "/")
    return f"/mnt/{s[0].lower()}{s[2:]}"


def _cmd(backend: str) -> tuple[list[str], str]:
    py = sys.executable
    if backend == "A":
        return [py, str(HERE / "gl_worker.py")], "gl"
    if backend == "B":
        return (["wsl", "-d", WSL_DISTRO, "--", "env", "LIBGL_ALWAYS_SOFTWARE=1",
                 "GALLIUM_DRIVER=llvmpipe", "python3", _wsl_path(HERE / "gl_worker.py")], "gl")
    if backend == "C-sw":
        return [py, str(HERE / "chromium_worker.py"), "swiftshader"], "essl"
    if backend == "C-gpu":
        return [py, str(HERE / "chromium_worker.py"), "gpu"], "essl"
    raise ValueError(f"unknown backend {backend!r}")


def get_renderer(backend: str, wrap_version: str = "v1") -> WorkerRenderer:
    cmd, kind = _cmd(backend)
    r = WorkerRenderer(backend, cmd, kind, env=dict(os.environ), wrap_version=wrap_version)
    if backend == "B" and "llvmpipe" not in r.renderer_string:
        r.close()
        raise RuntimeError(f"B is not llvmpipe: {r.renderer_string}")
    return r


@cache
def available_backends() -> tuple[str, ...]:
    ok = []
    for b in ALL_BACKENDS:
        try:
            get_renderer(b).close()
            ok.append(b)
        except Exception:  # noqa: BLE001, S112  probe: any failure = unavailable
            continue
    return tuple(ok)
