"""Post-hoc: read gl.getShaderPrecisionFormat(FRAGMENT_SHADER, HIGH_FLOAT/HIGH_INT) in the same
Chromium launch configurations the harness uses for C-sw and C-gpu. Renderer A is desktop
GLSL 3.30, where precision qualifiers are ignored and float is 32-bit by specification, so it
is not queried. Writes precision_query.csv. Touches no frozen file."""
from __future__ import annotations

import csv
from pathlib import Path

from playwright.sync_api import sync_playwright

from sdiv.render.chromium_worker import ARGS

JS = """() => { const gl = document.createElement('canvas').getContext('webgl2');
  const q = (t) => { const f = gl.getShaderPrecisionFormat(gl.FRAGMENT_SHADER, t);
                     return [f.rangeMin, f.rangeMax, f.precision]; };
  return {renderer: gl.getParameter(gl.RENDERER), hf: q(gl.HIGH_FLOAT), hi: q(gl.HIGH_INT)}; }"""

rows = []
with sync_playwright() as p:
    for mode in ("swiftshader", "gpu"):
        b = p.chromium.launch(headless=True, args=ARGS[mode])
        r = b.new_page().evaluate(JS)
        b.close()
        rows.append({"backend": "C-sw" if mode == "swiftshader" else "C-gpu", "webgl_renderer": r["renderer"],
                     "highp_float_rangeMin_rangeMax_precisionBits": r["hf"],
                     "highp_int_rangeMin_rangeMax_precisionBits": r["hi"]})
out = Path(__file__).parent / "precision_query.csv"
with out.open("w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(rows[0]))
    w.writeheader()
    w.writerows(rows)
for r in rows:
    print(r)
