"""H4 (secondary, frozen prereg-v2): "not a one-GPU artifact". After dropping backend A, at
least half of the sin-hash users' divergence remains when comparing only C-sw (software)
vs C-gpu (NVIDIA D3D11) - i.e. the sin-hash divergence found in H1 is not an artifact of one
particular GPU (A, the Intel iGPU). This needs no new renderer: it is a re-analysis of
arm (a)'s existing pair-level data (3 backends already rendered for H1), restricted to the
C-sw|C-gpu pair, for the same sin-hash population as H1. A 4th renderer (backend B,
WSL/llvmpipe) was attempted for broader vendor diversity beyond what H4 itself requires, but
WSL is not usable on this machine (python3-venv/pip would not install); H4 as pre-registered
does not depend on it.

Writes data/results/h4.json and numbers.json["h4"].
"""
from __future__ import annotations

import json

import pandas as pd

from sdiv import config
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash
from sdiv.metrics import PairMetrics, is_divergent
from sdiv.pipeline import pair_table, render_corpus


def population() -> list[tuple[str, str, str]]:  # identical selection to run_h1.population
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
    # Same group-prefix convention as run_h1.py's arm "a", so this hits the already-rendered
    # cache instead of re-rendering 56 shaders x 3 backends.
    items = [(f"h1a__{g}", i, src) for g, i, src in pop]
    rows = render_corpus(items, config.BACKENDS, wrap_version="v2")
    pairs = pair_table(rows)
    pairs["orig_group"] = pairs["group"].str.split("__", n=1).str[1]

    by_pair = {}
    for pair_name, g in pairs.groupby("pair"):
        per_shader = g.groupby(["orig_group", "id"]).apply(
            lambda t: any(is_divergent(PairMetrics(r.flip, r.ssim, r.pixel_frac, r.max_abs))
                         for r in t.itertuples()), include_groups=False)
        by_pair[pair_name] = {"n": len(per_shader), "diverged": int(per_shader.sum()),
                              "rate": round(float(per_shader.mean()), 6) if len(per_shader) else None}

    any_pair = pairs.groupby(["orig_group", "id"]).apply(
        lambda t: any(is_divergent(PairMetrics(r.flip, r.ssim, r.pixel_frac, r.max_abs))
                     for r in t.itertuples()), include_groups=False)
    any_pair_rate = float(any_pair.mean())
    a_dropped_rate = by_pair.get("C-gpu|C-sw", {}).get("rate")  # pair_table sorts names: A < C-gpu < C-sw
    out = {
        "population": len(pop),
        "by_pair": by_pair,
        "any_pair_rate": round(any_pair_rate, 6),  # all 3 backends; matches H1 arm (a) 76.8%
        "a_dropped_rate": a_dropped_rate,  # C-sw|C-gpu only, i.e. backend A dropped
        "fraction_of_divergence_remaining_without_A": (
            round(a_dropped_rate / any_pair_rate, 6) if a_dropped_rate and any_pair_rate else None),
        "h4_claim_at_least_half_remains": (
            a_dropped_rate >= 0.5 * any_pair_rate if a_dropped_rate is not None else None),
    }
    (config.RESULTS / "h4.json").write_text(json.dumps(out, indent=1), encoding="utf-8")
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["h4"] = out
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(out, indent=1, default=int))


if __name__ == "__main__":
    main()
