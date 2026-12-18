"""Standalone GL render worker (stdlib + numpy + moderngl only).

Runs as a subprocess so a hung or crashing shader can be killed without taking the
harness down. Also runs unchanged inside WSL2 for the Mesa llvmpipe backend.

Protocol: one JSON request per stdin line, one JSON response per stdout line.
  request : {"src": <full wrapped GLSL>, "times": [...], "size": [w, h]}
  response: {"ok": bool, "log": str, "frames": [b64 RGBA8 bytes, top row first],
             "nan": [int per t], "inf": [int per t], "renderer": str}
Quantization: the fragment output is written to a GL_RGBA8 framebuffer, so the driver
performs the float->UNORM8 conversion (GL spec: round to nearest). The same framebuffer
format is used on every backend. A second RGBA32F pass counts NaN/Inf pixels.
"""
from __future__ import annotations

import base64
import json
import sys

import moderngl
import numpy as np

VERT = """#version 330 core
in vec2 p; void main(){ gl_Position = vec4(p, 0.0, 1.0); }"""
QUAD = np.array([-1, -1, 3, -1, -1, 3], dtype="f4")  # one full-screen triangle


def _make_ctx() -> moderngl.Context:
    if sys.platform.startswith("linux"):
        return moderngl.create_standalone_context(require=330, backend="egl")
    return moderngl.create_standalone_context(require=330)


def _render(ctx: moderngl.Context, req: dict) -> dict:
    w, h = req["size"]
    try:
        prog = ctx.program(vertex_shader=VERT, fragment_shader=req["src"])
    except moderngl.Error as e:
        return {"ok": False, "log": str(e)}
    vao = ctx.vertex_array(prog, [(ctx.buffer(QUAD.tobytes()), "2f", "p")])
    fb8 = ctx.framebuffer([ctx.renderbuffer((w, h), 4, dtype="f1")])
    fb32 = ctx.framebuffer([ctx.renderbuffer((w, h), 4, dtype="f4")])
    if "iResolution" in prog:
        prog["iResolution"].value = (float(w), float(h), 1.0)
    if "iFrame" in prog:
        prog["iFrame"].value = 0
    frames, nans, infs = [], [], []
    for t in req["times"]:
        if "iTime" in prog:
            prog["iTime"].value = float(t)
        fb8.use(); fb8.clear(0, 0, 0, 1); vao.render(moderngl.TRIANGLES)
        img = np.frombuffer(fb8.read(components=4, dtype="f1"), np.uint8).reshape(h, w, 4)
        frames.append(base64.b64encode(np.ascontiguousarray(img[::-1]).tobytes()).decode())
        fb32.use(); fb32.clear(0, 0, 0, 1); vao.render(moderngl.TRIANGLES)
        f = np.frombuffer(fb32.read(components=4, dtype="f4"), np.float32).reshape(h, w, 4)
        rgb = f[..., :3]
        nans.append(int(np.isnan(rgb).any(axis=-1).sum()))
        infs.append(int(np.isinf(rgb).any(axis=-1).sum()))
    ctx.finish()
    for obj in (vao, fb8, fb32, prog):
        obj.release()
    return {"ok": True, "log": "", "frames": frames, "nan": nans, "inf": infs}


def main() -> None:
    ctx = _make_ctx()
    renderer = ctx.info["GL_RENDERER"]
    print(json.dumps({"ready": True, "renderer": renderer}), flush=True)
    for line in sys.stdin:
        if not line.strip():
            continue
        try:
            resp = _render(ctx, json.loads(line))
        except Exception as e:  # noqa: BLE001  report, never die silently
            resp = {"ok": False, "log": f"worker_error: {e!r}"}
        resp["renderer"] = renderer
        print(json.dumps(resp), flush=True)


if __name__ == "__main__":
    main()
