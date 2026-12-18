"""Reviewer item 3: float64 reference renderer.

Computes a float64 ground truth for sin(x) and fract(sin(x)*43758.5453) at the same
swept x values scripts/sin_error_benchmark.py uses, and reports each renderer's
(A/Intel, C-sw/SwiftShader, C-gpu/NVIDIA) mean and max absolute error against that
float64 reference, for both cases.

Read-only reuse of scripts/sin_error_benchmark.py: the PACK shader snippet, _shader(),
and _unpack() are copied verbatim from that file (per task constraints, that file is not
imported or modified) so this script can re-run the same synthetic-sweep render and get
the raw per-backend float32 readback, which sin_error_benchmark.py's own cached JSON
output does not retain (it only stores pairwise renderer-vs-renderer diffs).

Writes analysis/reviewer_items/reference_renderer.csv and prints the closest renderer.
Does not touch scripts/sin_error_benchmark.py, data/results/sin_error_benchmark.json,
paper/numbers.json, draft.tex, body.tex, or Makefile.
"""
from __future__ import annotations

import csv
from pathlib import Path

import numpy as np

from sdiv import config
from sdiv.render import get_renderer

# --- copied verbatim from scripts/sin_error_benchmark.py (see module docstring) ---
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

W = 512  # render width; 2 columns per sample (see PACK), so 256 samples per case

# Only the two cases the task asks for (sin_raw_small and hash_k43758), same x range
# (-10, 10) and expr as scripts/sin_error_benchmark.py's CASES dict.
CASES = {
    "sin_raw_small": (-10.0, 10.0, "sin(x)"),
    "hash_k43758": (-10.0, 10.0, "fract(sin(x) * 43758.5453)"),
}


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
    """frame: (H, W, 4) uint8, top row first. Row 0 only (x depends on fragCoord.x alone,
    every row is identical)."""
    row = frame[0, :, :4].astype(np.uint32)
    lo, hi = row[0::2], row[1::2]
    bits = lo[:, 0] | (lo[:, 1] << 8) | (lo[:, 2] << 16) | (hi[:, 0] << 24)
    return bits.astype(np.uint32).view(np.float32)


# --- end copied section ---


def _x_values(xmin: float, xmax: float, n_samples: int) -> np.ndarray:
    """Same x generation as _shader's `mix(xmin, xmax, idx/(n_samples-1))`, idx=0..n_samples-1."""
    t = np.arange(n_samples, dtype=np.float64) / (n_samples - 1)
    return xmin + t * (xmax - xmin)


def _f64_reference(case_name: str, x: np.ndarray) -> np.ndarray:
    if case_name == "sin_raw_small":
        return np.sin(x)
    if case_name == "hash_k43758":
        return np.mod(np.sin(x) * 43758.5453, 1.0)
    raise ValueError(f"unknown case {case_name!r}")


def main() -> None:
    n_samples = W // 2
    rows = []
    summary = {}  # case -> {backend: mean_abs_error}
    for case_name, (xmin, xmax, expr) in CASES.items():
        src = _shader(xmin, xmax, expr, n_samples=n_samples)
        x = _x_values(xmin, xmax, n_samples)
        ref = _f64_reference(case_name, x)

        backend_values = {}
        for b in config.BACKENDS:
            try:
                r = get_renderer(b, wrap_version="v2")
                out = r.render(src, times=(0.0,), size=(W, 1))
                r.close()
                backend_values[b] = _unpack(out.frames[0]).astype(np.float64)
            except Exception as e:  # noqa: BLE001 - report as TODO, never invent a number
                print(f"TODO: renderer {b!r} failed to initialize for case {case_name!r}: {e}")
                backend_values[b] = None

        summary[case_name] = {}
        for b, vals in backend_values.items():
            if vals is None:
                rows.append({
                    "case": case_name,
                    "backend": b,
                    "mean_abs_error_vs_f64": "TODO: renderer failed to initialize",
                    "max_abs_error_vs_f64": "TODO: renderer failed to initialize",
                })
                continue
            err = np.abs(vals - ref)
            finite = np.isfinite(err)
            mean_err = float(err[finite].mean()) if finite.any() else None
            max_err = float(err[finite].max()) if finite.any() else None
            summary[case_name][b] = mean_err
            rows.append({
                "case": case_name,
                "backend": b,
                "mean_abs_error_vs_f64": mean_err,
                "max_abs_error_vs_f64": max_err,
            })

    out_csv = Path(__file__).parent / "reference_renderer.csv"
    with out_csv.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=["case", "backend", "mean_abs_error_vs_f64", "max_abs_error_vs_f64"])
        writer.writeheader()
        writer.writerows(rows)

    # Which backend is closest overall: average of per-case mean_abs_error (only over
    # backends/cases that actually rendered - never invent a number for a failed one).
    overall = {}
    for case_name, bvals in summary.items():
        for b, mean_err in bvals.items():
            if mean_err is None:
                continue
            overall.setdefault(b, []).append(mean_err)
    overall_mean = {b: sum(v) / len(v) for b, v in overall.items() if v}
    closest = min(overall_mean, key=overall_mean.get) if overall_mean else None

    note_lines = ["Closest renderer to float64 reference (by mean abs error, averaged over cases):"]
    if closest is not None:
        for b, m in sorted(overall_mean.items(), key=lambda kv: kv[1]):
            note_lines.append(f"  {b}: avg mean_abs_error={m:.3e}")
        note_lines.append(f"Closest overall: {closest}")
    else:
        note_lines.append("  TODO: no renderer produced results")
    note_text = "\n".join(note_lines) + "\n"
    (Path(__file__).parent / "reference_renderer_closest.txt").write_text(note_text, encoding="utf-8")

    print(note_text)
    for r in rows:
        print(r)


if __name__ == "__main__":
    main()
