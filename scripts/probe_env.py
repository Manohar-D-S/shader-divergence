"""Probe renderer availability; print renderer strings as JSON."""
import json

out = {}
try:
    import moderngl
    ctx = moderngl.create_standalone_context(require=330)
    out["A"] = ctx.info["GL_RENDERER"] + " | " + ctx.info["GL_VERSION"]
except Exception as e:  # noqa: BLE001  process boundary: report, never die
    out["A"] = f"UNAVAILABLE: {e}"

from playwright.sync_api import sync_playwright

JS = """() => { const gl=document.createElement('canvas').getContext('webgl2');
 if(!gl) return 'no webgl2'; const e=gl.getExtension('WEBGL_debug_renderer_info');
 return e?gl.getParameter(e.UNMASKED_RENDERER_WEBGL):gl.getParameter(gl.RENDERER); }"""
cfgs = {"C-sw": ["--use-angle=swiftshader", "--enable-unsafe-swiftshader"],
        "C-gpu": ["--use-angle=d3d11", "--enable-gpu", "--ignore-gpu-blocklist"]}
with sync_playwright() as p:
    for k, args in cfgs.items():
        try:
            b = p.chromium.launch(headless=True, args=args)
            out[k] = b.new_page().evaluate(JS); b.close()
        except Exception as e:  # noqa: BLE001  process boundary: report, never die
            out[k] = f"UNAVAILABLE: {e}"
print(json.dumps(out, indent=1))
