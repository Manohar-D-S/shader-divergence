"""Group-2 follow-up (2026-12-15 review, items 2-3): continuous cross-renderer metrics for
every H1 arm (not just the binary diverged rate, which a few boundary pixels under the FLIP
threshold could flatter), and a `floor(X*k)/k` quantization-step sweep for arm (e) to show
the divergence-vs-fidelity trade-off as a curve instead of one point.

Reuses the render cache: arms a/b/c/d/e are already rendered (data/frames/*), so this is
fast for those. Only the new sweep k values (k != 1.0) need fresh rendering.

Writes data/results/h1_continuous_metrics.json and numbers.json["h1_continuous_metrics"].
"""
from __future__ import annotations

import json

import pandas as pd

from sdiv import config
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash
from sdiv.pipeline import outcomes, pair_table, render_corpus
from sdiv.rewrite import quantized_hash_k, range_reduce, sine_free, sine_free_whole

ARMS = {
    "a": lambda s: s,
    "b": range_reduce,
    "c": sine_free,
    "d": sine_free_whole,
    "e": lambda s: quantized_hash_k(s, 1.0),
}
SWEEP_K = (0.1, 0.25, 0.5, 1.0, 2.0, 4.0, 8.0, 16.0)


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


def arm_outcomes(pop: list[tuple[str, str, str]], group_prefix: str, rewrite) -> pd.DataFrame:
    """group_prefix must match the earlier scripts' naming (f"h1{arm}__") for the known arms
    a/b/c/d/e, or the render cache (keyed by backend+code, but looked up by group/id path)
    misses and everything re-renders from scratch even though the code is identical."""
    items = [(f"{group_prefix}__{g}", i, rewrite(src)) for g, i, src in pop]
    rows = render_corpus(items, config.BACKENDS, wrap_version="v2")
    o = outcomes(rows, pair_table(rows))
    o["orig_group"] = o["group"].str.split("__", n=1).str[1]
    o["valid"] = _valid(o)
    return o


def summarize(o: pd.DataFrame) -> dict:
    res = {}
    for sel_name, sel in (("all", None), ("llm", "llm"), ("human", "human")):
        sub = o
        if sel == "llm":
            sub = o[o["orig_group"] != "human"]
        elif sel == "human":
            sub = o[o["orig_group"] == "human"]
        v = sub[sub["valid"]]
        res[sel_name] = {
            "n": len(v), "diverged": int(v["diverged"].sum()),
            "diverged_rate": round(float(v["diverged"].mean()), 6) if len(v) else None,
            "mean_max_flip": round(float(v["max_flip"].mean()), 6) if len(v) else None,
            "median_max_flip": round(float(v["max_flip"].median()), 6) if len(v) else None,
            "max_max_flip": round(float(v["max_flip"].max()), 6) if len(v) else None,
            "mean_max_pixel_frac": round(float(v["max_pixel_frac"].mean()), 6) if len(v) else None,
            "median_max_pixel_frac": round(float(v["max_pixel_frac"].median()), 6) if len(v) else None,
        }
    return res


def main() -> None:
    pop = population()
    out = {"arms": {}, "quantization_sweep": {}}
    for name, rewrite in ARMS.items():
        o = arm_outcomes(pop, f"h1{name}", rewrite)  # matches run_h1*.py's naming -> cache hit
        out["arms"][name] = summarize(o)
    for k in SWEEP_K:
        o = arm_outcomes(pop, f"h1sweepk{k}", lambda s, k=k: quantized_hash_k(s, k))
        out["quantization_sweep"][_key(k)] = summarize(o)
    (config.RESULTS / "h1_continuous_metrics.json").write_text(json.dumps(out, indent=1), encoding="utf-8")
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["h1_continuous_metrics"] = out
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(out, indent=1, default=int))


if __name__ == "__main__":
    main()
