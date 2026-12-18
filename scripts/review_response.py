"""Response to the external abstract review (2026-12-15), the group-1 items answerable from
existing data with no new rendering: attributable fraction of the sin-hash idiom among all
diverging shaders, near-duplicate/memorization check, a complexity-adjusted model of
divergence, whether exclusion (attrition) correlates with shader length, FLIP-magnitude
distribution by divergence status, and an explicit note reconciling the two different n's
quoted for arm (c) across h1.json and h1d_posthoc.json. Exploratory, post-hoc, like
run_posthoc.py and run_h1d_posthoc.py. Writes numbers.json["review_response"].
"""
from __future__ import annotations

import json
import re
from itertools import combinations

import numpy as np
import pandas as pd
from sklearn.linear_model import LogisticRegression

from sdiv import config
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash
from sdiv.lint.engine import strip_comments

COMMENT_STRIP = strip_comments


def _src(g: str, i: str) -> str:
    f = config.HUMAN / f"{i}.glsl" if g == "human" else config.GENERATED / g / f"{i}.glsl"
    return f.read_text(encoding="utf-8")


def _loc(src: str) -> int:
    """Non-blank lines of comment-stripped source: a simple, defensible length proxy."""
    stripped = COMMENT_STRIP(src)
    return sum(1 for ln in stripped.splitlines() if ln.strip())


def attributable_fraction(out: pd.DataFrame) -> dict:
    v = out[_valid(out)].copy()
    v["idiom"] = [uses_sin_hash(_src(g, i)) for g, i in zip(v["group"], v["id"], strict=True)]
    res = {}
    for name, sub in (("pooled", v), ("llm", v[v["group"] != "human"]), ("human", v[v["group"] == "human"])):
        d = sub[sub["diverged"]]
        res[name] = {"n_diverged": len(d), "n_diverged_with_idiom": int(d["idiom"].sum()),
                     "fraction_with_idiom": round(float(d["idiom"].mean()), 6) if len(d) else None,
                     "n_nonidiom_diverged": int((~d["idiom"]).sum())}
    return res


_SHINGLE_K = 8  # characters; code-length shingles, not word n-grams (GLSL has no word boundaries
                # as reliable as English - "vec3"/"vec2" etc. would otherwise dominate)


def _shingles(text: str) -> frozenset[str]:
    text = re.sub(r"\s+", " ", text)  # collapse whitespace/indentation differences first
    if len(text) < _SHINGLE_K:
        return frozenset({text})
    return frozenset(text[i:i + _SHINGLE_K] for i in range(len(text) - _SHINGLE_K + 1))


def _jaccard(a: frozenset[str], b: frozenset[str]) -> float:
    if not a and not b:
        return 1.0
    inter = len(a & b)
    return inter / (len(a) + len(b) - inter)


def _close_pairs(items: dict, threshold: float) -> list[dict]:
    """O(pairs) Jaccard on precomputed shingle sets - fast even for ~35k pairs, unlike
    difflib.SequenceMatcher.ratio() on full source text, which has a pathological slow path
    on code with many repeated substrings (whitespace, common GLSL tokens) and took over 50
    minutes without finishing on this corpus before this rewrite."""
    keys = list(items)
    shingle_sets = {k: _shingles(items[k]) for k in keys}
    out = []
    for ka, kb in combinations(keys, 2):
        j = _jaccard(shingle_sets[ka], shingle_sets[kb])
        if j >= threshold:
            out.append({"a": ka, "b": kb, "jaccard": round(j, 4)})
    return out


def near_duplicates(out: pd.DataFrame, threshold: float = 0.8) -> dict:
    """8-char-shingle Jaccard similarity among idiom-using LLM shaders (same training-data
    idiom is plausibly copied near-verbatim, which would make them non-independent samples,
    not the constant literal alone: e.g. 43758.5453 appears in nearly every Shadertoy hash and
    would flag almost everything if matched on its own). Also checks overlap between the LLM
    and human corpora (memorization). Jaccard on whitespace-collapsed source, not
    difflib.SequenceMatcher.ratio() - see _close_pairs.
    """
    v = out[_valid(out)].copy()
    v["idiom"] = [uses_sin_hash(_src(g, i)) for g, i in zip(v["group"], v["id"], strict=True)]
    llm_idiom = v[(v["group"] != "human") & v["idiom"]]
    idiom_srcs = {f"{g}/{i}": COMMENT_STRIP(_src(g, i))
                  for g, i in zip(llm_idiom["group"], llm_idiom["id"], strict=True)}
    close_pairs = _close_pairs(idiom_srcs, threshold)

    llm = v[v["group"] != "human"]
    human = v[v["group"] == "human"]
    llm_sets = {f"{g}/{i}": _shingles(COMMENT_STRIP(_src(g, i)))
                for g, i in zip(llm["group"], llm["id"], strict=True)}
    human_sets = {f"{g}/{i}": _shingles(COMMENT_STRIP(_src(g, i)))
                  for g, i in zip(human["group"], human["id"], strict=True)}
    cross_hits = [{"human": hk, "llm": lk, "jaccard": round(j, 4)}
                  for hk, hs in human_sets.items() for lk, ls in llm_sets.items()
                  if (j := _jaccard(hs, ls)) >= threshold]

    return {"jaccard_threshold": threshold, "shingle_size_chars": _SHINGLE_K,
            "n_idiom_llm_shaders": len(idiom_srcs),
            "near_duplicate_pairs_among_idiom_llm": close_pairs,
            "n_near_duplicate_pairs": len(close_pairs),
            "llm_human_near_duplicates": cross_hits, "n_llm_human_near_duplicates": len(cross_hits)}


def complexity_adjusted_model(out: pd.DataFrame) -> dict:
    """Divergence ~ idiom + log(LOC) [+ model, LLM only], to check whether the idiom effect
    and the LLM/human gap survive adjusting for shader length (reviewer's complexity
    confound). A small logistic fit, not a claim of a validated predictive model - n is small
    for the human arm (115) and this is exploratory, same footing as run_posthoc.py.
    """
    v = out[_valid(out)].copy()
    v["idiom"] = [uses_sin_hash(_src(g, i)) for g, i in zip(v["group"], v["id"], strict=True)]
    v["log_loc"] = [np.log(max(_loc(_src(g, i)), 1)) for g, i in zip(v["group"], v["id"], strict=True)]

    def fit(sub: pd.DataFrame, extra_cols: list[str]) -> dict:
        cols = ["idiom", "log_loc", *extra_cols]
        X = sub[cols].astype(float).to_numpy()
        y = sub["diverged"].astype(int).to_numpy()
        if len(np.unique(y)) < 2:
            return {"n": len(sub), "note": "single class, cannot fit"}
        m = LogisticRegression(max_iter=2000).fit(X, y)
        return {"n": len(sub), "coef": dict(zip(cols, (round(float(c), 4) for c in m.coef_[0]), strict=True)),
                "intercept": round(float(m.intercept_[0]), 4),
                "idiom_odds_ratio_adjusted": round(float(np.exp(m.coef_[0][cols.index("idiom")])), 4)}

    llm = v[v["group"] != "human"].copy()
    llm["is_qwen"] = (llm["group"] == "qwen2.5-coder_7b").astype(float)
    human = v[v["group"] == "human"]
    return {"llm_idiom_logloc_model": fit(llm, ["is_qwen"]),
            "human_idiom_logloc": fit(human, []),
            "note": "coefficients on idiom/log_loc/is_qwen; idiom_odds_ratio_adjusted holds "
                    "log_loc (and is_qwen for LLM) fixed, vs. the unadjusted odds ratios in "
                    "numbers.json['posthoc']"}


def exclusion_vs_length(out: pd.DataFrame) -> dict:
    """Does the 32% (LLM) / 12% (human) exclusion rate (compile_mismatch/all_failed/
    nondeterministic) skew toward longer shaders? If so, the headline rates are biased by a
    complexity-correlated filter, not just randomly missing data."""
    out = out.copy()
    out["valid"] = _valid(out)
    out["loc"] = [_loc(_src(g, i)) for g, i in zip(out["group"], out["id"], strict=True)]
    res = {}
    for name, sub in (("llm", out[out["group"] != "human"]), ("human", out[out["group"] == "human"])):
        inc, exc = sub[sub["valid"]]["loc"], sub[~sub["valid"]]["loc"]
        res[name] = {"n_included": len(inc), "n_excluded": len(exc),
                     "mean_loc_included": round(float(inc.mean()), 2) if len(inc) else None,
                     "mean_loc_excluded": round(float(exc.mean()), 2) if len(exc) else None,
                     "median_loc_included": float(inc.median()) if len(inc) else None,
                     "median_loc_excluded": float(exc.median()) if len(exc) else None}
    return res


def flip_distribution(out: pd.DataFrame) -> dict:
    """max_flip quantiles by divergence status: a binary pass/fail hides whether a shader
    just cleared the threshold (near-imperceptible) or is wildly different."""
    v = out[_valid(out)]
    qs = [0.0, 0.25, 0.5, 0.75, 0.9, 1.0]
    # "q0".."q100", not "0.0".."1.0": a literal "." in a numbers.json key is indistinguishable
    # from nesting when the paper template walks a {{dotted.path}} placeholder.
    labels = [f"q{int(q * 100)}" for q in qs]
    res = {}
    for name, sub in (("pooled", v), ("llm", v[v["group"] != "human"]), ("human", v[v["group"] == "human"])):
        res[name] = {
            "diverged_quantiles": {lbl: round(float(x), 6) for lbl, x in
                                   zip(labels, sub.loc[sub["diverged"], "max_flip"].quantile(qs), strict=True)},
            "not_diverged_quantiles": {lbl: round(float(x), 6) for lbl, x in
                                       zip(labels, sub.loc[~sub["diverged"], "max_flip"].quantile(qs), strict=True)}}
    return res


def n_reconciliation() -> dict:
    """h1.json's primary test (a vs c) and h1d_posthoc.json's three-way comparison (a, c, d)
    report different n for the SAME nominal arm (c) because they are different paired
    subsets, not different data: h1.json pairs a and c alone (n=56, nothing excludes a
    shader there unless a or c itself is invalid). h1d_posthoc.json additionally requires d
    to be valid for the SAME shader before it enters any of that script's comparisons
    (including c_vs_d), so shaders where only arm (d) failed to compile are dropped from
    every number reported there, shrinking n to 52."""
    h1 = json.loads((config.RESULTS / "h1.json").read_text(encoding="utf-8"))
    h1d = json.loads((config.RESULTS / "h1d_posthoc.json").read_text(encoding="utf-8"))
    return {
        "h1_primary_a_vs_c": {"n": h1["primary_a_vs_c_all"]["n_paired"],
                              "rate_a": h1["primary_a_vs_c_all"]["rate_x"],
                              "rate_c": h1["primary_a_vs_c_all"]["rate_y"]},
        "h1d_three_way_a_vs_d": {"n": h1d["a_vs_d_all"]["n_paired"],
                                 "rate_a": h1d["a_vs_d_all"]["rate_x"]},
        "h1d_three_way_c_vs_d": {"n": h1d["c_vs_d_all"]["n_paired"],
                                 "rate_c": h1d["c_vs_d_all"]["rate_x"],
                                 "rate_d": h1d["c_vs_d_all"]["rate_y"]},
        "explanation": ("Same arm (c), different paired subset: h1.json pairs only a&c "
                        "(n=56); h1d_posthoc.json additionally requires d to be valid for "
                        "that shader (n=52, 4 shaders excluded there only because arm (d) "
                        "hit compile_mismatch on them)."),
    }


def main() -> None:
    out = pd.read_csv(config.RESULTS / "outcomes.csv")
    res = {
        "status": "post-hoc, written in response to the 2026-12-15 abstract review",
        "attributable_fraction": attributable_fraction(out),
        "near_duplicates": near_duplicates(out),
        "complexity_adjusted": complexity_adjusted_model(out),
        "exclusion_vs_length": exclusion_vs_length(out),
        "flip_distribution": flip_distribution(out),
        "n_reconciliation": n_reconciliation(),
    }
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["review_response"] = res
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(res, indent=1, default=int))


if __name__ == "__main__":
    main()
