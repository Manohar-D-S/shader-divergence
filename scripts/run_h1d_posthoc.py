"""Post-hoc extension of H1, added after the frozen primary test (a vs c) did not reach
significance (see data/results/h1.json, numbers.json["h1"]). Exploratory, not pre-registered.

Arm (d): every sin/cos call in the whole shader is quarantined (sdiv.rewrite.sine_free_whole),
not just inside the matched idiom span as in (c). Same population, backends and divergence
definition as H1 (frozen prereg-v2). Tests whether (c)'s residual divergence is dataflow
contamination from trig calls outside the idiom (if (d) drops further) or confounding by
code unrelated to any trig call (if it does not).

Writes data/results/h1d_posthoc.json and numbers.json["h1d_posthoc"].
"""
from __future__ import annotations

import json

import pandas as pd

from sdiv import config
from sdiv.analysis import stats
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash
from sdiv.pipeline import outcomes, pair_table, render_corpus
from sdiv.rewrite import sine_free, sine_free_whole

ARMS = {"a": lambda s: s, "c": sine_free, "d": sine_free_whole}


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


def main() -> None:
    pop = population()
    res = {arm: arm_outcomes(pop, arm) for arm in ARMS}  # a, c re-rendered but cache-hit (free)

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
        out[f"a_vs_d_{name}"] = compare(pick(res["a"]), pick(res["d"]))
        out[f"c_vs_d_{name}"] = compare(pick(res["c"]), pick(res["d"]))
    (config.RESULTS / "h1d_posthoc.json").write_text(json.dumps(out, indent=1), encoding="utf-8")
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["h1d_posthoc"] = out
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
