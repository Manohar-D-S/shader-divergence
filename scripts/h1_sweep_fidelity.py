"""Completes the quantization-sweep trade-off curve from h1_continuous_metrics.py: that
script has the divergence side (per k); this adds the fidelity side (mean FLIP of each
rewrite vs the original, same backend, same pattern as run_h1e_posthoc.py's
fidelity_vs_original) so the two can be plotted against each other as one curve, per the
2026-12-15 review's item 3.

Writes numbers.json["h1_sweep_fidelity"].
"""
from __future__ import annotations

import json

import numpy as np
import pandas as pd

from sdiv import config
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash
from sdiv.metrics import mean_flip
from sdiv.render import get_renderer
from sdiv.rewrite import quantized_hash_k

SWEEP_K = (0.1, 0.25, 0.5, 1.0, 2.0, 4.0, 8.0, 16.0)
REF_BACKEND = "C-gpu"


def _key(k: float) -> str:
    """'k0_1' not '0.1': numbers.json keys become {{dotted.paths}} in the paper template,
    and a literal '.' in a key is indistinguishable there from nesting."""
    return f"k{k}".replace(".", "_")


def population() -> list[tuple[str, str, str]]:
    o = pd.read_csv(config.RESULTS / "outcomes.csv")
    o = o[_valid(o)]
    pop = []
    for g, i in zip(o["group"], o["id"], strict=True):
        f = config.HUMAN / f"{i}.glsl" if g == "human" else config.GENERATED / g / f"{i}.glsl"
        src = f.read_text(encoding="utf-8")
        if uses_sin_hash(src):
            pop.append((g, i, src))
    return pop


def main() -> None:
    pop = population()
    r = get_renderer(REF_BACKEND, wrap_version="v2")
    try:
        originals = {}
        for g, i, src in pop:
            res = r.render(src)
            originals[(g, i)] = res.frames[0] if res.status == "ok" else None
        out = {}
        for k in SWEEP_K:
            flips = []
            for g, i, src in pop:
                a0 = originals[(g, i)]
                if a0 is None:
                    continue
                rr = r.render(quantized_hash_k(src, k))
                if rr.status != "ok":
                    continue
                flips.append(mean_flip(a0, rr.frames[0]))
            out[_key(k)] = {"n": len(flips),
                          "mean_flip_vs_original": round(float(np.mean(flips)), 6) if flips else None,
                          "median_flip_vs_original": round(float(np.median(flips)), 6) if flips else None,
                          "max_flip_vs_original": round(float(np.max(flips)), 6) if flips else None}
    finally:
        r.close()
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["h1_sweep_fidelity"] = out
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
