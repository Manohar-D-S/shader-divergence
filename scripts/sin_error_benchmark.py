"""Group-2 item (2026-12-15 review): direct evidence for the asserted mechanism (GPUs do not
compute sin/cos bit-identically; the hash idiom amplifies that into visible divergence),
rather than inferring it only from shader-level outcomes.

Renders a synthetic sweep shader on all 3 backends, reads back the exact float bits of
sin(x) and fract(sin(x)*k) via a lossless float->RGBA8 pack/unpack (no color quantization,
unlike every other render in this project), and reports the raw per-backend disagreement at
each swept x, plus how much a hash multiplier k amplifies it. Writes
data/results/sin_error_benchmark.json and numbers.json["sin_error_benchmark"].

This establishes that the disagreement exists and that multiplying it by k reproduces
divergence-scale differences; it is not a full predictive model fit against the corpus
(the review's "beat the linter" suggestion) - that needs per-shader argument extraction,
flagged separately as a further step.
"""
from __future__ import annotations

import json

import numpy as np

from sdiv import config
from sdiv.render import get_renderer

PACK = """
// 2 output pixels per sample: the wrapper always forces alpha to 1.0 (see wrap.py), so one
// RGBA8 pixel only has 3 usable bytes (24 bits), not 4 - not enough for an exact float32.
// Column 2*i holds the low 24 bits in RGB; column 2*i+1 holds the high 8 bits in R.
void _mb_pack(float v, float colInPair, out vec4 fragColor) {
    uint b = floatBitsToUint(v);
    if (colInPair < 1.0) {
        fragColor = vec4(float((b >> 0u) & 255u), float((b >> 8u) & 255u),
                         float((b >> 16u) & 255u), 255.0) / 255.0;
    } else {
        fragColor = vec4(float((b >> 24u) & 255u), 0.0, 0.0, 255.0) / 255.0;
    }
}
"""

# (name, x range, expression). k=43758.5453 is the canonical Shadertoy hash multiplier (also
# used in the project's own idiom detector docstring); 13758.5453/78.233 variants seen in the
# corpus are covered by the same mechanism at a smaller scale.
CASES = {
    "sin_raw_small": (-10.0, 10.0, "sin(x)"),
    "sin_raw_wide": (-1000.0, 1000.0, "sin(x)"),
    "hash_k43758": (-10.0, 10.0, "fract(sin(x) * 43758.5453)"),
    "hash_k1000": (-10.0, 10.0, "fract(sin(x) * 1000.0)"),
}
W = 512  # render width; 2 columns per sample (see PACK), so 256 samples per case


def _shader(xmin: float, xmax: float, expr: str, n_samples: int) -> str:
    return PACK + f"""
void mainImage(out vec4 fragColor, in vec2 fragCoord) {{
    float idx = floor(fragCoord.x / 2.0);
    float t = idx / {float(n_samples - 1)};
    float x = mix({xmin}, {xmax}, t);
    float v = {expr};
    _mb_pack(v, mod(fragCoord.x, 2.0), fragColor);
}}
"""


def _unpack(frame: np.ndarray) -> np.ndarray:
    """frame: (H, W, 4) uint8, top row first (see render/base.py); W must be even, one
    sample per column pair (see PACK). Row 0 only (x depends on fragCoord.x alone, every
    row is identical)."""
    row = frame[0, :, :4].astype(np.uint32)
    lo, hi = row[0::2], row[1::2]
    bits = lo[:, 0] | (lo[:, 1] << 8) | (lo[:, 2] << 16) | (hi[:, 0] << 24)
    return bits.astype(np.uint32).view(np.float32)


def main() -> None:
    res = {}
    for name, (xmin, xmax, expr) in CASES.items():
        src = _shader(xmin, xmax, expr, n_samples=W // 2)
        values = {}
        for b in config.BACKENDS:
            r = get_renderer(b, wrap_version="v2")
            out = r.render(src, times=(0.0,), size=(W, 1))
            r.close()
            values[b] = _unpack(out.frames[0])
        backends = list(values)
        abs_diffs = {}
        for i in range(len(backends)):
            for j in range(i + 1, len(backends)):
                a, b = backends[i], backends[j]
                d = np.abs(values[a].astype(np.float64) - values[b].astype(np.float64))
                finite = np.isfinite(d)
                abs_diffs[f"{a}|{b}"] = {
                    "max_abs_diff": float(d[finite].max()) if finite.any() else None,
                    "mean_abs_diff": float(d[finite].mean()) if finite.any() else None,
                    "frac_nonzero": float((d[finite] > 0).mean()) if finite.any() else None,
                }
        res[name] = {"x_range": [xmin, xmax], "expr": expr, "n_samples": W // 2,
                    "pairwise_abs_diff": abs_diffs}
    (config.RESULTS / "sin_error_benchmark.json").write_text(json.dumps(res, indent=1), encoding="utf-8")
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["sin_error_benchmark"] = res
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
