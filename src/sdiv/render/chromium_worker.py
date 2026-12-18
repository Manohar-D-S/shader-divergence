"""Chromium/ANGLE WebGL2 render worker. Same JSON-lines protocol as gl_worker.py.

argv[1] is the ANGLE mode ("swiftshader" or "gpu"). Rendering goes to an offscreen RGBA8
framebuffer read with readPixels, so canvas compositing / premultiplied alpha never touch
the result. If EXT_color_buffer_float exists, an RGBA32F pass counts NaN/Inf pixels.
"""
from __future__ import annotations

import base64
import ctypes
import json
import sys
from ctypes import POINTER, byref, c_void_p, wintypes

from playwright.sync_api import sync_playwright

NVIDIA_VENDOR_ID = 0x10DE


def _nvidia_adapter_luid() -> int | None:
    """DXGI adapter LUID of the first NVIDIA adapter, or None if there is none.

    `--force_high_performance_gpu` alone does not move ANGLE off the integrated GPU on this
    hybrid-graphics laptop (observed 2026-12: C-gpu reported Intel, not the RTX 4050).
    Chromium's `--use-adapter-luid` picks the adapter directly and is honored (verified by
    probe). The LUID is a per-boot/driver-install machine value, so it is discovered here
    rather than hardcoded.
    """
    try:
        dxgi = ctypes.windll.dxgi
    except (AttributeError, OSError):
        return None

    class _LUID(ctypes.Structure):
        _fields_ = [("LowPart", wintypes.DWORD), ("HighPart", wintypes.LONG)]

    class _DESC1(ctypes.Structure):
        _fields_ = [
            ("Description", wintypes.WCHAR * 128), ("VendorId", wintypes.UINT),
            ("DeviceId", wintypes.UINT), ("SubSysId", wintypes.UINT), ("Revision", wintypes.UINT),
            ("DedicatedVideoMemory", ctypes.c_size_t), ("DedicatedSystemMemory", ctypes.c_size_t),
            ("SharedSystemMemory", ctypes.c_size_t), ("AdapterLuid", _LUID), ("Flags", wintypes.UINT),
        ]

    class _GUID(ctypes.Structure):
        _fields_ = [("Data1", wintypes.DWORD), ("Data2", wintypes.WORD),
                    ("Data3", wintypes.WORD), ("Data4", ctypes.c_byte * 8)]

    import uuid
    b = uuid.UUID("770aae78-f26f-4dba-a829-253c83d1b387").bytes_le  # IID_IDXGIFactory1
    iid = _GUID(int.from_bytes(b[0:4], "little"), int.from_bytes(b[4:6], "little"),
                int.from_bytes(b[6:8], "little"), (ctypes.c_byte * 8)(*b[8:16]))

    create = dxgi.CreateDXGIFactory1
    create.restype, create.argtypes = wintypes.LONG, [POINTER(_GUID), POINTER(c_void_p)]
    factory = c_void_p()
    if create(byref(iid), byref(factory)) != 0:
        return None
    fvtbl = ctypes.cast(factory, POINTER(POINTER(c_void_p))).contents
    enum_adapters1 = ctypes.WINFUNCTYPE(wintypes.LONG, c_void_p, wintypes.UINT, POINTER(c_void_p))(fvtbl[12])
    get_desc1 = ctypes.WINFUNCTYPE(wintypes.LONG, c_void_p, POINTER(_DESC1))
    release = ctypes.WINFUNCTYPE(ctypes.c_ulong, c_void_p)

    found = None
    i = 0
    while enum_adapters1(factory, i, byref(adapter := c_void_p())) == 0:
        avtbl = ctypes.cast(adapter, POINTER(POINTER(c_void_p))).contents
        desc = _DESC1()
        get_desc1(avtbl[10])(adapter, byref(desc))
        if found is None and desc.VendorId == NVIDIA_VENDOR_ID:
            found = (desc.AdapterLuid.HighPart << 32) | (desc.AdapterLuid.LowPart & 0xFFFFFFFF)
        release(avtbl[2])(adapter)
        i += 1
    release(ctypes.cast(factory, POINTER(POINTER(c_void_p))).contents[2])(factory)
    return found


def _gpu_args() -> list[str]:
    args = ["--use-angle=d3d11", "--force_high_performance_gpu", "--ignore-gpu-blocklist"]
    luid = _nvidia_adapter_luid()
    if luid is not None:
        args.append(f"--use-adapter-luid={luid}")
    return args


ARGS = {
    "swiftshader": ["--use-angle=swiftshader", "--enable-unsafe-swiftshader"],
    "gpu": _gpu_args(),
}

JS = r"""
([src, times, w, h]) => {
  const c = new OffscreenCanvas(w, h);
  const gl = c.getContext('webgl2', {antialias: false, preserveDrawingBuffer: true});
  if (!gl) return {ok: false, log: 'no webgl2'};
  const sh = (type, s) => { const o = gl.createShader(type); gl.shaderSource(o, s);
    gl.compileShader(o); return o; };
  const vs = sh(gl.VERTEX_SHADER, '#version 300 es\nin vec2 p; void main(){ gl_Position = vec4(p, 0.0, 1.0); }');
  const fs = sh(gl.FRAGMENT_SHADER, src);
  if (!gl.getShaderParameter(fs, gl.COMPILE_STATUS))
    return {ok: false, log: gl.getShaderInfoLog(fs) || 'compile failed'};
  const pr = gl.createProgram(); gl.attachShader(pr, vs); gl.attachShader(pr, fs);
  gl.bindAttribLocation(pr, 0, 'p'); gl.linkProgram(pr);
  if (!gl.getProgramParameter(pr, gl.LINK_STATUS))
    return {ok: false, log: gl.getProgramInfoLog(pr) || 'link failed'};
  gl.useProgram(pr);
  const b = gl.createBuffer(); gl.bindBuffer(gl.ARRAY_BUFFER, b);
  gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1,-1,3,-1,-1,3]), gl.STATIC_DRAW);
  gl.enableVertexAttribArray(0); gl.vertexAttribPointer(0, 2, gl.FLOAT, false, 0, 0);
  const fbo = (fmt) => { const rb = gl.createRenderbuffer(); gl.bindRenderbuffer(gl.RENDERBUFFER, rb);
    gl.renderbufferStorage(gl.RENDERBUFFER, fmt, w, h); const f = gl.createFramebuffer();
    gl.bindFramebuffer(gl.FRAMEBUFFER, f);
    gl.framebufferRenderbuffer(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.RENDERBUFFER, rb); return f; };
  const f8 = fbo(gl.RGBA8);
  const hasF = !!gl.getExtension('EXT_color_buffer_float');
  const f32 = hasF ? fbo(gl.RGBA32F) : null;
  const u = (n) => gl.getUniformLocation(pr, n);
  if (u('iResolution')) gl.uniform3f(u('iResolution'), w, h, 1);
  if (u('iFrame')) gl.uniform1i(u('iFrame'), 0);
  gl.viewport(0, 0, w, h);
  const frames = [], nan = [], inf = [];
  for (const t of times) {
    if (u('iTime')) gl.uniform1f(u('iTime'), t);
    gl.bindFramebuffer(gl.FRAMEBUFFER, f8); gl.clearColor(0,0,0,1); gl.clear(gl.COLOR_BUFFER_BIT);
    gl.drawArrays(gl.TRIANGLES, 0, 3);
    const px = new Uint8Array(w * h * 4); gl.readPixels(0, 0, w, h, gl.RGBA, gl.UNSIGNED_BYTE, px);
    let s = ''; for (let i = 0; i < px.length; i += 8192)
      s += String.fromCharCode.apply(null, px.subarray(i, i + 8192));
    frames.push(btoa(s));
    if (hasF) {
      gl.bindFramebuffer(gl.FRAMEBUFFER, f32); gl.clear(gl.COLOR_BUFFER_BIT);
      gl.drawArrays(gl.TRIANGLES, 0, 3);
      const fp = new Float32Array(w * h * 4); gl.readPixels(0, 0, w, h, gl.RGBA, gl.FLOAT, fp);
      let n = 0, k = 0;
      for (let i = 0; i < fp.length; i += 4) {
        const a = fp[i], b2 = fp[i+1], c2 = fp[i+2];
        if (a !== a || b2 !== b2 || c2 !== c2) n++;
        else if (!isFinite(a) || !isFinite(b2) || !isFinite(c2)) k++;
      }
      nan.push(n); inf.push(k);
    }
  }
  const lost = gl.isContextLost();
  return {ok: !lost, log: lost ? 'context_lost' : '', frames, nan: hasF ? nan : null, inf: hasF ? inf : null,
          flipped: true};
}
"""
INFO = """() => { const gl = new OffscreenCanvas(1,1).getContext('webgl2');
  const e = gl.getExtension('WEBGL_debug_renderer_info');
  return e ? gl.getParameter(e.UNMASKED_RENDERER_WEBGL) : gl.getParameter(gl.RENDERER); }"""


def _flip_rows(b64: str, w: int, h: int) -> str:
    raw = base64.b64decode(b64)
    row = w * 4
    return base64.b64encode(b"".join(raw[i * row:(i + 1) * row] for i in range(h - 1, -1, -1))).decode()


def main() -> None:
    mode = sys.argv[1]
    with sync_playwright() as p:
        browser = p.chromium.launch(headless=True, args=ARGS[mode])
        page = browser.new_page()
        renderer = page.evaluate(INFO)
        print(json.dumps({"ready": True, "renderer": renderer}), flush=True)
        for line in sys.stdin:
            if not line.strip():
                continue
            try:
                req = json.loads(line)
                w, h = req["size"]
                resp = page.evaluate(JS, [req["src"], req["times"], w, h])
                if resp.get("ok"):  # readPixels is bottom row first; return top row first
                    resp["frames"] = [_flip_rows(f, w, h) for f in resp["frames"]]
            except Exception as e:  # noqa: BLE001  process boundary: report, never die
                resp = {"ok": False, "log": f"worker_error: {e!r}"}
            resp["renderer"] = renderer
            print(json.dumps(resp), flush=True)
        browser.close()


if __name__ == "__main__":
    main()
