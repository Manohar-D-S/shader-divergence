"""Post-hoc follow-up to reference_renderer.py: the original sweep covered only x in [-10, 10],
but the sin-hash idiom's real arguments (e.g. dot(fragCoord, k) with k ~ (12.99, 78.23)) reach
the thousands. Re-run the same raw-float32 readback over wider ranges and report, for each
range, (a) per-backend error vs a float64 reference and (b) pairwise backend disagreement,
so the Intel/NVIDIA/SwiftShader relationship at idiom-realistic magnitudes is visible.

x is built exactly in float32 (x = (idx - 128) * 2**s), so every backend and the float64
reference see identical inputs. Writes reference_renderer_range.csv. Touches no frozen file.
"""
from __future__ import annotations

import csv
import itertools
from pathlib import Path

import numpy as np

from sdiv import config
from sdiv.render import get_renderer
from reference_renderer import PACK, W, _unpack  # same dir; verbatim copies of the harness

N = W // 2  # 256 samples
SCALES = {"+-16": -3, "+-1024": 3, "+-8192": 6, "+-16384": 7}  # x = (idx-128) * 2**s
EXPRS = {"sin_raw": "sin(x)", "hash_k43758": "fract(sin(x) * 43758.5453)"}


def shader(s: int, expr: str) -> str:
    return PACK + f"""
void mainImage(out vec4 fragColor, in vec2 fragCoord) {{
    float idx = floor(fragCoord.x / 2.0);
    float x = (idx - 128.0) * {float(2.0 ** s)};
    float v = {expr};
    _mb_pack(v, mod(fragCoord.x, 2.0), fragColor);
}}
"""


def main() -> None:
    rows = []
    for rname, s in SCALES.items():
        x = (np.arange(N, dtype=np.float64) - 128.0) * 2.0 ** s
        for cname, expr in EXPRS.items():
            ref = np.sin(x) if cname == "sin_raw" else np.mod(np.sin(x) * 43758.5453, 1.0)
            vals = {}
            for b in config.BACKENDS:
                r = get_renderer(b, wrap_version="v2")
                out = r.render(shader(s, expr), times=(0.0,), size=(W, 1))
                r.close()
                vals[b] = _unpack(out.frames[0]).astype(np.float64)
            for b, v in vals.items():
                e = np.abs(v - ref)
                rows.append({"range": rname, "case": cname, "kind": "vs_f64", "item": b,
                             "mean_abs": float(e.mean()), "max_abs": float(e.max())})
            for a, b in itertools.combinations(vals, 2):
                e = np.abs(vals[a] - vals[b])
                rows.append({"range": rname, "case": cname, "kind": "pair", "item": f"{a}|{b}",
                             "mean_abs": float(e.mean()), "max_abs": float(e.max())})
    out = Path(__file__).parent / "reference_renderer_range.csv"
    with out.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    for r in rows:
        print(f"{r['range']:>8} {r['case']:<12} {r['kind']:<6} {r['item']:<14} mean={r['mean_abs']:.3e} max={r['max_abs']:.3e}")


if __name__ == "__main__":
    main()
