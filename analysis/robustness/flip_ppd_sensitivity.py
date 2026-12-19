"""Reviewer item 2: sensitivity of the FLIP-based divergence rate to the "ppd"
(pixels-per-degree) viewing parameter.

The primary metric (src/sdiv/metrics.py::mean_flip) calls
    flip.evaluate(ref, tst, "LDR")
with inputsRGB=True (default) and an empty parameters dict, which the
flip_evaluator library resolves to ppd=67 (see its own docstring). No
viewing-distance/monitor-width ("vc") override is set anywhere in this repo.

This script does NOT change that primary definition (frozen in docs/ANALYSIS_PLAN.md).
It only recomputes FLIP on the already-cached rendered frames at ppd=40, 67 and
100, to see how much the paper's headline divergence rate would move if a
different (but still plausible) viewing-condition assumption had been used.
No frames are re-rendered. This is a post-hoc sensitivity check, not a change
to the primary analysis.

Divergence definition used here (matches the rest of the paper): a shader is
"diverged" if, across every pair of renderer backends and every sampled time
value, the FLIP mean error exceeds config.FLIP_THRESHOLD (0.02) for at least
one pair/time. This mirrors how `max_flip` is derived in
src/sdiv/pipeline.py (pair_table + outcomes), but recomputed at each ppd
instead of reusing the cached ppd=67 values.

Usage:
    .venv\\Scripts\\python.exe analysis\\robustness\\flip_ppd_sensitivity.py
"""
from __future__ import annotations

import itertools
from pathlib import Path

import flip_evaluator as flip
import numpy as np
import pandas as pd
from PIL import Image

from sdiv import config

PPDS = (40, 67, 100)
OUT_CSV = Path(__file__).resolve().parent / "flip_ppd_sensitivity.csv"


def _load_frame(backend: str, group: str, sid: str, k: int) -> np.ndarray:
    """Same loading convention as sdiv.pipeline.load_frame, RGB only (no alpha needed here)."""
    img = np.asarray(Image.open(config.FRAMES / backend / group / f"{sid}_t{k}.png"))
    return img[..., :3]


def _flip_at_ppd(a: np.ndarray, b: np.ndarray, ppd: int) -> float:
    """Local variant of sdiv.metrics.mean_flip that threads the ppd parameter through.
    metrics.py is frozen (reviewer-item constraint), so this is kept local to this script."""
    ref = np.ascontiguousarray(a, dtype=np.float32) / 255.0
    tst = np.ascontiguousarray(b, dtype=np.float32) / 255.0
    _, mean, _ = flip.evaluate(ref, tst, "LDR", parameters={"ppd": ppd})
    return float(mean)


def _valid_shaders() -> pd.DataFrame:
    """Reuse the same valid-shader filter as sdiv.analysis.divergence._valid:
    not compile_mismatch, not all_failed, not nondeterministic. For these rows
    n_ok == n_backends, i.e. every backend in config.BACKENDS rendered ok and
    has cached frames for every t in config.TIMES."""
    df = pd.read_csv(config.RESULTS / "outcomes.csv")
    valid = ~df["compile_mismatch"] & ~df["all_failed"] & ~df["nondeterministic"]
    return df[valid][["group", "id"]].reset_index(drop=True)


def _max_flip_for_shader(group: str, sid: str, ppd: int) -> float:
    best = 0.0
    for b1, b2 in itertools.combinations(config.BACKENDS, 2):
        for k in range(len(config.TIMES)):
            f1 = _load_frame(b1, group, sid, k)
            f2 = _load_frame(b2, group, sid, k)
            if np.array_equal(f1, f2):
                continue  # identical frames -> flip is exactly 0, skip the call
            val = _flip_at_ppd(f1, f2, ppd)
            best = max(best, val)
    return best


def _model_label(group: str) -> str:
    if group == "llama3.1_8b":
        return "llama"
    if group == "qwen2.5-coder_7b":
        return "qwen"
    if group == "human":
        return "human"
    return group


def main() -> None:
    shaders = _valid_shaders()
    print(f"{len(shaders)} valid shaders (not compile_mismatch/all_failed/nondeterministic)")

    per_shader_max_flip: dict[int, dict[tuple[str, str], float]] = {ppd: {} for ppd in PPDS}
    for i, row in enumerate(shaders.itertuples(index=False)):
        for ppd in PPDS:
            per_shader_max_flip[ppd][(row.group, row.id)] = _max_flip_for_shader(row.group, row.id, ppd)
        if (i + 1) % 25 == 0 or i + 1 == len(shaders):
            print(f"  {i + 1}/{len(shaders)} shaders done")

    shaders = shaders.assign(model=shaders["group"].map(_model_label))

    out_rows = []
    for ppd in PPDS:
        flips = shaders.apply(lambda r: per_shader_max_flip[ppd][(r.group, r.id)], axis=1)
        diverged = flips > config.FLIP_THRESHOLD

        llm_mask = shaders["model"] != "human"
        out_rows.append({
            "ppd": ppd,
            "llm_divergence_rate": round(float(diverged[llm_mask].mean()), 4),
            "n": int(llm_mask.sum()),
            "qwen_divergence_rate": round(float(diverged[shaders["model"] == "qwen"].mean()), 4),
            "n_qwen": int((shaders["model"] == "qwen").sum()),
            "llama_divergence_rate": round(float(diverged[shaders["model"] == "llama"].mean()), 4),
            "n_llama": int((shaders["model"] == "llama").sum()),
            "human_divergence_rate": round(float(diverged[shaders["model"] == "human"].mean()), 4),
            "n_human": int((shaders["model"] == "human").sum()),
        })

    result = pd.DataFrame(out_rows)
    result.to_csv(OUT_CSV, index=False)
    print(result.to_string(index=False))

    # Sanity check against the existing (ppd=67, cached) max_flip column in outcomes.csv.
    full = pd.read_csv(config.RESULTS / "outcomes.csv")
    valid = ~full["compile_mismatch"] & ~full["all_failed"] & ~full["nondeterministic"]
    llm = full[valid & (full["group"] != "human")]
    existing_flip_only_rate = (llm["max_flip"] > config.FLIP_THRESHOLD).mean()
    existing_diverged_rate = llm["diverged"].mean()
    print(f"\nsanity check (ppd=67): recomputed llm_divergence_rate = "
          f"{result.loc[result['ppd'] == 67, 'llm_divergence_rate'].item():.4f}")
    print(f"  existing outcomes.csv max_flip>{config.FLIP_THRESHOLD} rate = {existing_flip_only_rate:.4f}")
    print(f"  existing outcomes.csv 'diverged' (flip OR pixel_frac) rate  = {existing_diverged_rate:.4f}")


if __name__ == "__main__":
    main()
