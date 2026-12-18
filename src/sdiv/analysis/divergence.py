"""RQ1-RQ3 numbers from per-shader outcomes (PREREG). Pure function -> JSON-able dict."""
from __future__ import annotations

import numpy as np
import pandas as pd

from sdiv import config
from sdiv.analysis import stats


def _r(x: float) -> float | None:
    return None if x is None or (isinstance(x, float) and np.isnan(x)) else round(float(x), 6)


def _rp(x: float) -> float | None:
    """Round a p-value to 3 significant figures; unlike _r's fixed 6 decimals, this does not
    collapse a genuinely tiny p-value (e.g. 1.4e-10) to 0.0."""
    if x is None or (isinstance(x, float) and np.isnan(x)):
        return None
    x = float(x)
    return 0.0 if x == 0.0 else float(f"{x:.3g}")


def _valid(out: pd.DataFrame) -> pd.Series:
    return ~out["compile_mismatch"] & ~out["all_failed"] & ~out["nondeterministic"]


def _rate_block(g: pd.DataFrame, resamples: int) -> dict:
    v = g[_valid(g)]
    lo, hi = stats.bootstrap_ci(v["diverged"].to_numpy(), resamples=resamples)
    return {"n_total": len(g), "n_valid": len(v), "diverged": int(v["diverged"].sum()),
            "rate": _r(v["diverged"].mean() if len(v) else np.nan), "ci": [_r(lo), _r(hi)],
            "compile_mismatch": int(g["compile_mismatch"].sum()),
            "all_failed": int(g["all_failed"].sum()),
            "nondeterministic": int(g["nondeterministic"].sum()),
            "rate_mismatch_as_diverged": _r(
                (g["diverged"] | g["compile_mismatch"])[~g["all_failed"] & ~g["nondeterministic"]].mean())}


def rq1(out: pd.DataFrame, pairs: pd.DataFrame, resamples: int) -> dict:
    res = {grp: _rate_block(g, resamples) for grp, g in out.groupby("group")}
    llm = out[out["group"] != "human"]
    res["llm_pooled"] = _rate_block(llm, resamples)
    v = llm[_valid(llm)]
    res["by_category"] = {c: _r(g["diverged"].mean()) for c, g in v.groupby("category")}
    res["by_category_n"] = {c: len(g) for c, g in v.groupby("category")}
    if len(pairs):
        p = pairs.merge(v[["group", "id"]], on=["group", "id"])
        p = p.assign(div=(p["flip"] > config.FLIP_THRESHOLD)
                     | (p["pixel_frac"] > config.PIXEL_FRACTION_THRESHOLD))
        per_shader = p.groupby(["group", "id", "pair"])["div"].any().reset_index()
        res["by_pair"] = {k: _r(g["div"].mean()) for k, g in per_shader.groupby("pair")}
        per_t = p.groupby(["group", "id", "t"])["div"].any().reset_index()
        res["by_t"] = {"t" + str(k).replace(".", "_"): _r(g["div"].mean()) for k, g in per_t.groupby("t")}
    return res


def rq2(out: pd.DataFrame, rules: tuple[str, ...]) -> dict:
    llm, hum = out[out["group"] != "human"], out[out["group"] == "human"]
    fl, fh = (llm["n_primary"] > 0), (hum["n_primary"] > 0)
    t = stats.two_proportion(int(fl.sum()), len(llm), int(fh.sum()), len(hum))
    per_rule, pvals = {}, []
    for r in rules:
        a, b = int((llm[f"flag_{r}"] > 0).sum()), int((hum[f"flag_{r}"] > 0).sum())
        tr = stats.two_proportion(a, len(llm), b, len(hum))
        per_rule[r] = {"llm_rate": _r(a / len(llm)), "human_rate": _r(b / len(hum)),
                       "odds_ratio": _r(tr.odds_ratio), "p": _rp(tr.p), "test": tr.test}
        pvals.append(tr.p)
    for r, padj in zip(rules, stats.holm(pvals), strict=True):
        per_rule[r]["p_holm"] = _rp(padj)
    main, ctrl = llm[~llm["is_control"]], llm[llm["is_control"]]
    ctrl_block = None
    if len(ctrl) and len(main):
        tc = stats.two_proportion(int((main["n_primary"] > 0).sum()), len(main),
                                  int((ctrl["n_primary"] > 0).sum()), len(ctrl))
        ctrl_block = {"main_flag_rate": _r((main["n_primary"] > 0).mean()),
                      "control_flag_rate": _r((ctrl["n_primary"] > 0).mean()),
                      "p": _rp(tc.p), "test": tc.test}
    return {"llm_flag_rate": _r(fl.mean()), "human_flag_rate": _r(fh.mean()),
            "llm_mean_flags": _r(llm["n_primary"].mean()),
            "human_mean_flags": _r(hum["n_primary"].mean()),
            "test": t.test, "z": _r(t.z), "p": _rp(t.p), "odds_ratio": _r(t.odds_ratio),
            "or_ci": [_r(t.or_lo), _r(t.or_hi)], "per_rule": per_rule,
            "control_prompts": ctrl_block}


def rq3(out: pd.DataFrame, rules: tuple[str, ...]) -> dict:
    res = {}
    # "human" added separately from "pooled"/"llm": at a 96% UB-flag rate the human arm is
    # near-saturated (little variance in the predictor), so its AUC must be read on its own,
    # not folded into "pooled", where it would be propped up by the less-saturated LLM arm.
    for name, sub in (("pooled", out), ("llm", out[out["group"] != "human"]),
                      ("human", out[out["group"] == "human"])):
        v = sub[_valid(sub)]
        y = v["diverged"].astype(int).to_numpy()
        X = v[[f"flag_{r}" for r in rules]].to_numpy(dtype=float)
        flagged, unflagged = v[v["n_primary"] > 0], v[v["n_primary"] == 0]
        block = {"n": len(v), "n_diverged": int(y.sum()),
                 "n_flagged": len(flagged), "n_flagged_diverged": int(flagged["diverged"].sum()),
                 "n_unflagged": len(unflagged), "n_unflagged_diverged": int(unflagged["diverged"].sum()),
                 "div_rate_flagged": _r(flagged["diverged"].mean()),
                 "div_rate_unflagged": _r(unflagged["diverged"].mean())}
        if len(flagged) and len(unflagged):
            fk, fn = int(flagged["diverged"].sum()), len(flagged)
            uk, un = int(unflagged["diverged"].sum()), len(unflagged)
            from scipy.stats import fisher_exact
            _, fisher_p = fisher_exact([[fk, fn - fk], [uk, un - uk]])
            block["flagged_vs_unflagged_p"] = _rp(float(fisher_p))
            block["flagged_vs_unflagged_test"] = "fisher"
        if len(np.unique(y)) == 2 and np.bincount(y).min() >= 2:
            cv = stats.cv_auc(X, y)
            block["cv_auc"] = _r(cv.mean_auc)
            block["fold_aucs"] = [_r(a) for a in cv.fold_aucs]
            fa = np.array(cv.fold_aucs)
            se = fa.std(ddof=1) / np.sqrt(len(fa))
            block["cv_auc_ci"] = [_r(cv.mean_auc - 1.96 * se), _r(cv.mean_auc + 1.96 * se)]
            block["rule_auc"] = {r: _r(stats.auc(y, X[:, k])) if X[:, k].any() else None
                                 for k, r in enumerate(rules)}
        res[name] = block
    return res


def compute_numbers(out: pd.DataFrame, pairs: pd.DataFrame, rules: tuple[str, ...] =
                    config.PRIMARY_RULES, resamples: int = config.BOOTSTRAP_RESAMPLES) -> dict:
    return {"rq1": rq1(out, pairs, resamples), "rq2": rq2(out, rules), "rq3": rq3(out, rules)}
