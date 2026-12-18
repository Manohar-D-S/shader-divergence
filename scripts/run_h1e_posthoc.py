"""Group-2 item (2026-12-15 review): post-hoc arm (e), the fairer "robust hash" baseline the
review asked for. (c) hashes floatBitsToUint(X) directly; if X disagrees across renderers by
even 1 ULP, the avalanche hash amplifies that (confirmed causally: sin_error_benchmark.py
shows raw sin(x) disagreeing by ~1e-4 between backends, and the SAME disagreement turns a
hash's output disagreement into ~1/3, uniform-random scale). (e) hashes floor(X) instead
(sdiv.rewrite.quantized_hash), which should be immune to sub-1.0 disagreement.

Also runs the fidelity check the review asked for: does the rewrite still look like the
original? Mean/max FLIP between the original (a) and each rewritten arm, on one reference
backend (C-gpu), per shader. A "fix" that changes the image a lot is a different image, not
a validated mitigation.

Same population, backends and divergence definition as H1 (frozen prereg-v2). Writes
data/results/h1e_posthoc.json and numbers.json["h1e_posthoc"].
"""
from __future__ import annotations

import json

import numpy as np
import pandas as pd

from sdiv import config
from sdiv.analysis import stats
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash
from sdiv.metrics import mean_flip
from sdiv.pipeline import outcomes, pair_table, render_corpus
from sdiv.rewrite import quantized_hash, sine_free

ARMS = {"a": lambda s: s, "c": sine_free, "e": quantized_hash}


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


def arm_outcomes(pop: list[tuple[str, str, str]], arm: str) -> pd.DataFrame:
    items = []
    for g, i, src in pop:
        code = ARMS[arm](src)
        d = config.DATA / "h1" / arm / g
        d.mkdir(parents=True, exist_ok=True)
        (d / f"{i}.glsl").write_text(code, encoding="utf-8")
        items.append((f"h1{arm}__{g}", i, code))
    rows = render_corpus(items, config.BACKENDS, wrap_version="v2")
    o = outcomes(rows, pair_table(rows))
    o["orig_group"] = o["group"].str.split("__", n=1).str[1]
    o["valid"] = _valid(o)
    return o.set_index(["orig_group", "id"])


def compare(x: pd.DataFrame, y: pd.DataFrame) -> dict:
    both = x.index[x["valid"]].intersection(y.index[y["valid"]])
    dx, dy = x.loc[both, "diverged"], y.loc[both, "diverged"]
    b = int((dx & ~dy).sum())
    c = int((~dx & dy).sum())
    return {"n_paired": len(both), "rate_x": round(float(dx.mean()), 6) if len(both) else None,
            "rate_y": round(float(dy.mean()), 6) if len(both) else None,
            "b_fixed": b, "c_broken": c, "mcnemar_p": stats.mcnemar(b, c)}


def fidelity(pop: list[tuple[str, str, str]], ref_backend: str = "C-gpu") -> dict:
    """Mean/max FLIP between (a)'s and each rewritten arm's render on one backend, per group."""
    from sdiv.render import get_renderer
    r = get_renderer(ref_backend, wrap_version="v2")
    try:
        orig_frames = {}
        for g, i, src in pop:
            res = r.render(src)
            orig_frames[(g, i)] = res.frames[0] if res.status == "ok" else None
        res_by_arm = {}
        for arm in ("c", "e"):
            flips = []
            for g, i, src in pop:
                a0 = orig_frames[(g, i)]
                if a0 is None:
                    continue
                rewritten = ARMS[arm](src)
                rr = r.render(rewritten)
                if rr.status != "ok":
                    continue
                flips.append(mean_flip(a0, rr.frames[0]))
            res_by_arm[arm] = {"n": len(flips), "mean_flip_vs_original": round(float(np.mean(flips)), 6)
                               if flips else None,
                               "max_flip_vs_original": round(float(np.max(flips)), 6) if flips else None}
    finally:
        r.close()
    return res_by_arm


def main() -> None:
    pop = population()
    res = {arm: arm_outcomes(pop, arm) for arm in ARMS}
    out = {"population": {"total": len(pop), "llm": sum(g != "human" for g, _, _ in pop),
                          "human": sum(g == "human" for g, _, _ in pop)}}
    for arm, o in res.items():
        out[f"arm_{arm}"] = {"valid": int(o["valid"].sum()), "diverged": int(o.loc[o["valid"], "diverged"].sum())}
    for name, sel in (("all", None), ("llm", "llm"), ("human", "human")):
        def pick(o: pd.DataFrame, sel: str | None = sel) -> pd.DataFrame:
            if sel is None:
                return o
            is_h = o.index.get_level_values(0) == "human"
            return o[is_h] if sel == "human" else o[~is_h]
        out[f"a_vs_e_{name}"] = compare(pick(res["a"]), pick(res["e"]))
        out[f"c_vs_e_{name}"] = compare(pick(res["c"]), pick(res["e"]))
    out["fidelity_vs_original"] = fidelity(pop)
    (config.RESULTS / "h1e_posthoc.json").write_text(json.dumps(out, indent=1), encoding="utf-8")
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["h1e_posthoc"] = out
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(out, indent=1, default=int))


if __name__ == "__main__":
    main()
