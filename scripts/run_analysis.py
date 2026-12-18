"""WP10: outcomes.csv + pairs.parquet -> paper/numbers.json (RQ1-RQ3) and paper figures.
RQ4 numbers are merged in by scripts/run_repair.py (key "rq4")."""
from __future__ import annotations

import json

import numpy as np
import pandas as pd

from sdiv import config
from sdiv.analysis import stats
from sdiv.analysis.divergence import _valid, compute_numbers
from sdiv.analysis.figures import all_figures

PAPER = config.ROOT / "paper"


def examples(out: pd.DataFrame, pairs: pd.DataFrame, n: int = 3) -> list:
    """Top-n diverged LLM shaders by max FLIP, one per category; worst (pair, t) each."""
    v = out[(out["group"] != "human") & out["diverged"] & _valid(out)]
    v = v.sort_values("max_flip", ascending=False).drop_duplicates("category").head(n)
    ex = []
    for r in v.itertuples():
        p = pairs[(pairs["group"] == r.group) & (pairs["id"] == r.id)].sort_values("flip").iloc[-1]
        a, b = p["pair"].split("|")
        ex.append((r.group, r.id, list(config.TIMES).index(p["t"]), a, b))
    return ex


def main() -> None:
    out = pd.read_csv(config.RESULTS / "outcomes.csv")
    pairs = pd.read_parquet(config.RESULTS / "pairs.parquet")
    numbers = compute_numbers(out, pairs)
    numbers["env"] = json.loads((config.RESULTS / "env.json").read_text(encoding="utf-8"))
    numbers["generation"] = (pd.read_csv(config.RESULTS / "generation.csv")
                             .groupby(["model", "status"]).size().unstack(fill_value=0)
                             .to_dict(orient="index"))
    old = PAPER / "numbers.json"
    if old.exists():  # keep blocks written by run_repair.py and the post-hoc analysis
        prev = json.loads(old.read_text(encoding="utf-8"))
        for key in ("rq4", "posthoc", "sensitivity", "h1", "h1d_posthoc", "h1e_posthoc", "h4",
                    "review_response", "sin_error_benchmark", "h1_continuous_metrics",
                    "h1_sweep_fidelity", "h1_contamination", "plasma_pow_check"):
            if key in prev:
                numbers[key] = prev[key]
    for alias, grp in (("qwen", "qwen2.5-coder_7b"), ("llama", "llama3.1_8b")):
        if grp in numbers["rq1"]:  # dot-free keys for paper placeholders
            numbers["rq1"][alias] = numbers["rq1"][grp]
    llm = out[(out["group"] != "human") & _valid(out)]
    y = llm["diverged"].astype(int).to_numpy()
    X = llm[[f"flag_{r}" for r in config.PRIMARY_RULES]].to_numpy(dtype=float)
    oof = None
    if len(np.unique(y)) == 2:
        cv = stats.cv_auc(X, y)
        oof = (y, cv.oof_scores, cv.mean_auc)
    PAPER.mkdir(exist_ok=True)
    old.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    ex = examples(out, pairs)
    numbers_ex = [{"group": g, "id": i, "t_index": k, "pair": f"{a}|{b}"} for g, i, k, a, b in ex]
    (config.RESULTS / "examples.json").write_text(json.dumps(numbers_ex, indent=1))
    all_figures(numbers, out, oof, ex, PAPER / "figures")
    print(json.dumps({k: numbers["rq1"][k]["rate"] for k in numbers["rq1"]
                      if isinstance(numbers["rq1"][k], dict) and "rate" in numbers["rq1"][k]}))


if __name__ == "__main__":
    main()
