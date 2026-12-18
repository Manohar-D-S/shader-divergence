"""PREREG v2, H1 (causal intervention, primary). Frozen at prereg-v2.

Population: v1 shaders (LLM + human) that use the sin-hash idiom (sdiv.idiom) and were valid
in v1. Three arms, rendered with wrapper v2 on the v1 backends:
  a = original, b = range-reduced, c = sine-free integer hash (sdiv.rewrite).
Outcome: cross-renderer divergence within each arm (v1 definition, corrected FLIP).
Primary: exact McNemar a vs c over shaders valid in both arms. Secondary: a vs b.
Rewritten sources are saved to data/h1/<arm>/ for the hand spot check.
Writes data/results/h1.json and numbers.json["h1"].
"""
from __future__ import annotations

import json

import pandas as pd

from sdiv import config
from sdiv.analysis import stats
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash
from sdiv.pipeline import outcomes, pair_table, render_corpus
from sdiv.rewrite import range_reduce, sine_free

ARMS = {"a": lambda s: s, "b": range_reduce, "c": sine_free}
OUT = config.DATA / "h1"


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


def arm_outcomes(pop: list[tuple[str, str, str]], arm: str) -> pd.DataFrame:
    items = []
    for g, i, src in pop:
        code = ARMS[arm](src)
        d = OUT / arm / g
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
    b = int((dx & ~dy).sum())   # diverged before, not after
    c = int((~dx & dy).sum())   # not before, diverged after
    return {"n_paired": len(both), "rate_x": round(float(dx.mean()), 6) if len(both) else None,
            "rate_y": round(float(dy.mean()), 6) if len(both) else None,
            "b_fixed": b, "c_broken": c, "mcnemar_p": stats.mcnemar(b, c)}


def main() -> None:
    pop = population()
    print(len(pop), "idiom shaders")
    res = {arm: arm_outcomes(pop, arm) for arm in ARMS}
    out = {"population": {"total": len(pop),
                          "llm": sum(g != "human" for g, _, _ in pop),
                          "human": sum(g == "human" for g, _, _ in pop)}}
    for arm, o in res.items():
        out[f"arm_{arm}"] = {"valid": int(o["valid"].sum()), "diverged": int(o.loc[o["valid"], "diverged"].sum()),
                             "compile_mismatch": int(o["compile_mismatch"].sum()),
                             "all_failed": int(o["all_failed"].sum()),
                             "nondeterministic": int(o["nondeterministic"].sum())}
    for name, sel in (("all", None), ("llm", "llm"), ("human", "human")):
        def pick(o: pd.DataFrame, sel: str | None = sel) -> pd.DataFrame:
            if sel is None:
                return o
            is_h = o.index.get_level_values(0) == "human"
            return o[is_h] if sel == "human" else o[~is_h]
        out[f"primary_a_vs_c_{name}"] = compare(pick(res["a"]), pick(res["c"]))
        out[f"secondary_a_vs_b_{name}"] = compare(pick(res["a"]), pick(res["b"]))
    (config.RESULTS / "h1.json").write_text(json.dumps(out, indent=1), encoding="utf-8")
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["h1"] = out
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
