"""Reviewer item 5: held-out replication run (generate -> render -> analyze).

Runs the SAME pipeline code as scripts/run_generate.py / scripts/run_full.py /
scripts/run_analysis.py, but entirely on the fresh held-out prompt set
(data/prompts/holdout_prompts.jsonl, tagged `holdout-v1`), with:
  * a NEW seed (HOLDOUT_SEED, distinct from sdiv.config.SEED) for LLM generation only
  * a SEPARATE llm cache: data/llm_cache_holdout/ (never touches data/llm_cache/)
  * SEPARATE generated-shader output: data/generated_holdout/<model>/ (never touches
    data/generated/)
  * a SEPARATE frame cache: data/frames_holdout/ (never touches data/frames/)
  * the unchanged render pipeline (sdiv.pipeline.render_corpus/pair_table/outcomes) and
    the unchanged linter (sdiv.lint) and idiom detector (sdiv.idiom)

This is a REPLICATION on fresh data, not a new causal test. Whatever it finds -- including
a null or contradictory result relative to the original run -- is reported as-is in
analysis/reviewer_items/holdout_results.json, labelled "holdout_replication".

No human corpus is regenerated here (the original human corpus is unchanged, data/frames/
is unchanged, and this script never reads or writes it); the comparison numbers below are
LLM-only, matching the two models re-generated for this holdout set.

Single entry point, meant to run unattended in the background:
    .venv/Scripts/python.exe analysis/reviewer_items/run_holdout.py
"""
from __future__ import annotations

import csv
import datetime as dt
import json
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.stats import fisher_exact
from tqdm import tqdm

from sdiv import config
from sdiv.analysis import stats
from sdiv.analysis.divergence import _valid
from sdiv.generate import cached_call, extract_code, ollama_call
from sdiv.idiom import uses_sin_hash
from sdiv.lint import ALL_RULES, lint
from sdiv.prompts import Prompt, load_prompts
from sdiv.wrap import prefilter

HERE = Path(__file__).parent
HOLDOUT_SEED = 4321  # distinct from config.SEED (1234); used only for this run's own
                      # generation and sampling, never written into config.py
assert HOLDOUT_SEED != config.SEED

HOLDOUT_PROMPTS_FILE = config.DATA / "prompts" / "holdout_prompts.jsonl"
HOLDOUT_CACHE = config.DATA / "llm_cache_holdout"
HOLDOUT_GENERATED = config.DATA / "generated_holdout"
HOLDOUT_FRAMES = config.DATA / "frames_holdout"
HOLDOUT_RESULTS_DIR = config.DATA / "results_holdout"
OUT_JSON = HERE / "holdout_results.json"


def safe(model: str) -> str:
    return model.replace(":", "_").replace("/", "_")


# ---------------------------------------------------------------------------
# (a) generation: same code path as scripts/run_generate.py, new seed/cache/output dir
# ---------------------------------------------------------------------------

def generate(prompts: list[Prompt]) -> pd.DataFrame:
    HOLDOUT_RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    rows = []
    for model in config.MODELS:
        d = HOLDOUT_GENERATED / safe(model)
        d.mkdir(parents=True, exist_ok=True)
        for p in tqdm(prompts, desc=f"generate {model}"):
            res = cached_call(model, p.text, config.LLM_TEMPERATURE, HOLDOUT_SEED, ollama_call,
                              cache_dir=HOLDOUT_CACHE)
            ex = extract_code(res["text"])
            reason = ex.reason if ex.code is None else (prefilter(ex.code) or "ok")
            if ex.code is not None:
                (d / f"{p.id}.glsl").write_text(ex.code, encoding="utf-8")
            rows.append({"model": model, "id": p.id, "category": p.category,
                         "is_control": p.is_control, "status": reason,
                         "tokens": res["tokens"], "latency_s": round(res["latency_s"], 2),
                         "date": dt.date.today().isoformat()})
    df = pd.DataFrame(rows)
    df.to_csv(HOLDOUT_RESULTS_DIR / "generation.csv", index=False)
    ok = int((df["status"] == "ok").sum())
    print(f"{ok}/{len(df)} usable holdout shaders")
    return df


def items(gen: pd.DataFrame) -> list[tuple[str, str, str]]:
    out = []
    for r in gen[gen["status"] == "ok"].itertuples():
        grp = safe(r.model)
        out.append((grp, r.id, (HOLDOUT_GENERATED / grp / f"{r.id}.glsl").read_text(encoding="utf-8")))
    return out


# ---------------------------------------------------------------------------
# (b) render: unchanged pipeline, pointed at a separate frame cache via a scoped
#     monkeypatch of config.FRAMES (restored in a `finally`; never edits config.py)
# ---------------------------------------------------------------------------

def render(its: list[tuple[str, str, str]]) -> tuple[pd.DataFrame, pd.DataFrame]:
    from sdiv.pipeline import outcomes as _outcomes
    from sdiv.pipeline import pair_table, render_corpus

    orig_frames = config.FRAMES
    config.FRAMES = HOLDOUT_FRAMES
    try:
        rows = render_corpus(its, config.BACKENDS)
        pairs = pair_table(rows)
        out = _outcomes(rows, pairs)
    finally:
        config.FRAMES = orig_frames
    rows.to_parquet(HOLDOUT_RESULTS_DIR / "results.parquet", index=False)
    pairs.to_parquet(HOLDOUT_RESULTS_DIR / "pairs.parquet", index=False)
    return out, pairs


def lint_table(its: list[tuple[str, str, str]]) -> pd.DataFrame:
    rows = []
    for g, i, code in its:
        counts = {f"flag_{r.id}": 0 for r in ALL_RULES}
        for f in lint(code):
            counts[f"flag_{f.rule_id}"] += 1
        rows.append({"group": g, "id": i, **counts})
    return pd.DataFrame(rows)


# ---------------------------------------------------------------------------
# (c) analysis: same primitives as sdiv.analysis.divergence / stats, reshaped for the
#     comparison this reviewer item asks for (LLM-only: no human corpus is re-rendered here)
# ---------------------------------------------------------------------------

def analyze(out: pd.DataFrame, its: list[tuple[str, str, str]], cats: dict[str, tuple[str, bool]]) -> dict:
    out = out.merge(lint_table(its), on=["group", "id"])
    out["category"] = [cats.get(i, ("", False))[0] for i in out["id"]]
    out["is_control"] = [cats.get(i, ("", False))[1] for i in out["id"]]
    out["n_primary"] = out[[f"flag_{r}" for r in config.PRIMARY_RULES]].sum(axis=1)
    out.to_csv(HOLDOUT_RESULTS_DIR / "outcomes.csv", index=False)

    srcs = {(g, i): code for g, i, code in its}
    out["idiom"] = [uses_sin_hash(srcs[(g, i)]) for g, i in zip(out["group"], out["id"], strict=True)]

    v = out[_valid(out)]
    lo, hi = stats.bootstrap_ci(v["diverged"].to_numpy())
    overall = {"n_total": len(out), "n_valid": len(v), "n_diverged": int(v["diverged"].sum()),
              "rate": round(float(v["diverged"].mean()), 6) if len(v) else None,
              "ci": [round(lo, 6), round(hi, 6)],
              "compile_mismatch": int(out["compile_mismatch"].sum()),
              "all_failed": int(out["all_failed"].sum()),
              "nondeterministic": int(out["nondeterministic"].sum())}

    per_model = {}
    for grp, g in out.groupby("group"):
        gv = g[_valid(g)]
        glo, ghi = stats.bootstrap_ci(gv["diverged"].to_numpy())
        per_model[grp] = {"n_total": len(g), "n_valid": len(gv), "n_diverged": int(gv["diverged"].sum()),
                          "rate": round(float(gv["diverged"].mean()), 6) if len(gv) else None,
                          "ci": [round(glo, 6), round(ghi, 6)]}

    a, b = v[v["idiom"]], v[~v["idiom"]]
    idiom_block = {"n_idiom": len(a), "n_nonidiom": len(b),
                  "idiom_usage_rate": round(len(a) / len(v), 6) if len(v) else None,
                  "div_rate_idiom": round(float(a["diverged"].mean()), 6) if len(a) else None,
                  "div_rate_nonidiom": round(float(b["diverged"].mean()), 6) if len(b) else None}
    if len(a) and len(b):
        t = stats.two_proportion(int(a["diverged"].sum()), len(a), int(b["diverged"].sum()), len(b))
        idiom_block.update(test=t.test, p=t.p, odds_ratio=round(t.odds_ratio, 6),
                           or_ci=[round(t.or_lo, 6), round(t.or_hi, 6)])

    flagged, unflagged = v[v["n_primary"] > 0], v[v["n_primary"] == 0]
    ub_block = {"n_flagged": len(flagged), "n_unflagged": len(unflagged),
               "div_rate_flagged": round(float(flagged["diverged"].mean()), 6) if len(flagged) else None,
               "div_rate_unflagged": round(float(unflagged["diverged"].mean()), 6) if len(unflagged) else None}
    if len(flagged) and len(unflagged):
        fk, fn = int(flagged["diverged"].sum()), len(flagged)
        uk, un = int(unflagged["diverged"].sum()), len(unflagged)
        ub_block["flagged_vs_unflagged_diff"] = round(fk / fn - uk / un, 6)
        _, p = fisher_exact([[fk, fn - fk], [uk, un - uk]])
        ub_block["flagged_vs_unflagged_p"] = float(p)
        ub_block["flagged_vs_unflagged_test"] = "fisher"

    cv_block = {"status": "not computed: need >= 2 examples of both classes"}
    y = v["diverged"].astype(int).to_numpy()
    X = v[[f"flag_{r}" for r in config.PRIMARY_RULES]].to_numpy(dtype=float)
    if len(np.unique(y)) == 2 and np.bincount(y).min() >= 2:
        cv = stats.cv_auc(X, y)
        cv_block = {"mean_auc": round(cv.mean_auc, 6),
                   "fold_aucs": [round(a, 6) for a in cv.fold_aucs]}

    return {
        "label": "holdout_replication",
        "note": "LLM-only replication on a fresh, non-overlapping held-out prompt set "
                "(tag holdout-v1); not a primary result. No human corpus was re-rendered.",
        "seed": HOLDOUT_SEED, "temperature": config.LLM_TEMPERATURE,
        "n_scope": overall,
        "llm_divergence_rate": {"rate": overall["rate"], "ci": overall["ci"], "n": overall["n_valid"]},
        "per_model_rate": per_model,
        "idiom": idiom_block,
        "ub_flag_divergence": ub_block,
        "linter_cv_auc": cv_block,
    }


def main() -> None:
    prompts = load_prompts(HOLDOUT_PROMPTS_FILE)
    cats = {p.id: (p.category, p.is_control) for p in prompts}
    gen = generate(prompts)
    its = items(gen)
    print(len(its), "holdout shaders to render")
    out, _pairs = render(its)
    results = analyze(out, its, cats)
    OUT_JSON.write_text(json.dumps(results, indent=2, sort_keys=True), encoding="utf-8")
    print("wrote", OUT_JSON)
    print(json.dumps(results, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
