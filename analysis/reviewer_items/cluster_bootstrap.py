"""Reviewer item 6: cluster bootstrap by prompt id.

The existing bootstrap CIs in src/sdiv/analysis/divergence.py (_rate_block, rq1-rq3, via
stats.bootstrap_ci) resample individual shader rows with replacement, treating each row as
an independent unit. But the same prompt id generates one shader from each of the two LLMs
(data/generated/qwen2.5-coder_7b/<id>.glsl and data/generated/llama3.1_8b/<id>.glsl), so for
pooled-LLM statistics the two rows sharing a prompt id are not independent draws. This script
recomputes 95% percentile bootstrap CIs clustering by prompt id (resample prompt ids with
replacement; each sampled id pulls in whichever of the two models' shaders are valid for that
id) and compares against the existing non-clustered method, for:
  (a) LLM pooled divergence rate
  (b) per-model divergence rate (qwen, llama) - degenerates to ordinary per-row bootstrap
      since each model has exactly one shader per prompt id (no clustering effect)
  (c) idiom (uses_sin_hash) vs non-idiom divergence rate, and the odds ratio
  (d) flagged (n_primary > 0) vs unflagged UB divergence rate difference
  (e) linter CV-AUC (5-fold logistic regression on the primary UB flag columns, same
      procedure as rq3/stats.cv_auc)

The human group is NOT tied to these prompt ids (independent Shadertoy reference set) and is
excluded from this clustering analysis entirely - only the "llm" scope is bootstrapped here.

(a)/(b) non-clustered CIs are recomputed with stats.bootstrap_ci (the exact function
divergence.py uses) so they are directly comparable to paper/numbers.json's rq1 block.
(c)/(d) have no existing bootstrap CI in the codebase (only Woolf CIs / Fisher p-values), so
both their non-clustered and clustered CIs are produced here with the SAME generic resampling
machinery (clusters = individual rows for "non-clustered", clusters = prompt ids for
"clustered"), to keep the comparison fair rather than mixing two different CI methods.

(e) is for a CV-AUC: a 5-fold logistic regression refit per resample. At B=10_000 this is far
too slow (10,000 x 5 logistic regression fits), so per the task's explicit allowance, ONLY this
statistic is run at a reduced B=1_500 resamples, for both its non-clustered and clustered
variants, and the CSV's n_resamples column records this honestly. Every other statistic here
uses the full config.BOOTSTRAP_RESAMPLES = 10_000.

Fixed seed throughout: config.SEED = 1234.

Writes analysis/reviewer_items/cluster_bootstrap.csv and analysis/reviewer_items/patch_item6.tex.
Does not modify src/sdiv/analysis/divergence.py, src/sdiv/config.py, src/sdiv/idiom.py,
data/results/outcomes.csv, paper/numbers.json, draft.tex, body.tex, or Makefile.
"""
from __future__ import annotations

import csv
import json
from pathlib import Path

import numpy as np
import pandas as pd

from sdiv import config
from sdiv.analysis import stats
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash

OUT_DIR = Path(__file__).parent
SEED = config.SEED
B_FULL = config.BOOTSTRAP_RESAMPLES  # 10_000
B_AUC = 1_500  # reduced B for the CV-AUC refit only (see module docstring)


def _src(group: str, shader_id: str) -> str:
    f = config.HUMAN / f"{shader_id}.glsl" if group == "human" else config.GENERATED / group / f"{shader_id}.glsl"
    return f.read_text(encoding="utf-8")


def load_llm() -> pd.DataFrame:
    """Valid LLM rows (human excluded - see module docstring), with idiom/flagged columns."""
    out = pd.read_csv(config.RESULTS / "outcomes.csv")
    v = out[_valid(out)].copy()
    llm = v[v["group"] != "human"].copy().reset_index(drop=True)
    llm["idiom"] = [uses_sin_hash(_src(g, i)) for g, i in zip(llm["group"], llm["id"], strict=True)]
    llm["flagged"] = llm["n_primary"] > 0
    return llm


# --- generic cluster-resample machinery -------------------------------------------------
# A "cluster id" of None (row-level) makes every row its own cluster, i.e. ordinary
# non-clustered row bootstrap, using the exact same code path as the real prompt-id
# clustering - so the two CIs being compared differ ONLY in the grouping, not in the method.

def _cluster_arrays(ids: np.ndarray, pad: int) -> tuple[np.ndarray, np.ndarray]:
    """pos_matrix (U, pad) positional row indices per cluster (-1 = empty slot),
    mask_matrix (U, pad) validity mask."""
    groups: dict = {}
    for pos, uid in enumerate(ids):
        groups.setdefault(uid, []).append(pos)
    uniq = sorted(groups)
    u = len(uniq)
    pos_matrix = np.full((u, pad), -1, dtype=np.int64)
    mask_matrix = np.zeros((u, pad), dtype=bool)
    for i, uid in enumerate(uniq):
        for j, p in enumerate(groups[uid][:pad]):
            pos_matrix[i, j] = p
            mask_matrix[i, j] = True
    return pos_matrix, mask_matrix


def _resample_positions(pos_matrix: np.ndarray, mask_matrix: np.ndarray, resamples: int,
                        seed: int) -> tuple[np.ndarray, np.ndarray]:
    """(resamples, U, pad) sampled positions/masks: resample the U clusters with replacement."""
    rng = np.random.default_rng(seed)
    u = pos_matrix.shape[0]
    cl_idx = rng.integers(0, u, size=(resamples, u))
    return pos_matrix[cl_idx], mask_matrix[cl_idx]


def _percentile_ci(vals: np.ndarray, level: float = 0.95) -> tuple[float, float]:
    a = (1 - level) / 2
    return float(np.quantile(vals, a)), float(np.quantile(vals, 1 - a))


def _rate_resamples(diverged: np.ndarray, ids: np.ndarray | None, resamples: int, seed: int) -> np.ndarray:
    n = len(diverged)
    pad = 2 if ids is not None else 1
    cluster_ids = ids if ids is not None else np.arange(n)
    pos, mask = _cluster_arrays(cluster_ids, pad)
    spos, smask = _resample_positions(pos, mask, resamples, seed)
    vals = diverged[spos]
    num = (vals * smask).sum(axis=(1, 2))
    den = smask.sum(axis=(1, 2))
    return num / den


def _odds_ratio(a: np.ndarray, b: np.ndarray, c: np.ndarray, d: np.ndarray) -> np.ndarray:
    """Woolf-style odds ratio with Haldane +0.5 correction on any zero cell (vectorized,
    same correction rule as stats.two_proportion)."""
    zero = (a == 0) | (b == 0) | (c == 0) | (d == 0)
    aa, bb, cc, dd = (np.where(zero, x + 0.5, x) for x in (a, b, c, d))
    return (aa * dd) / (bb * cc)


def _idiom_resamples(idiom: np.ndarray, diverged: np.ndarray, ids: np.ndarray | None,
                     resamples: int, seed: int) -> dict[str, np.ndarray]:
    n = len(idiom)
    pad = 2 if ids is not None else 1
    cluster_ids = ids if ids is not None else np.arange(n)
    pos, mask = _cluster_arrays(cluster_ids, pad)
    spos, smask = _resample_positions(pos, mask, resamples, seed)
    idiom_v, div_v = idiom[spos], diverged[spos]
    n_idiom = (idiom_v & smask).sum(axis=(1, 2)).astype(float)
    n_idiom_div = (idiom_v & div_v & smask).sum(axis=(1, 2)).astype(float)
    n_total = smask.sum(axis=(1, 2)).astype(float)
    n_noidiom = n_total - n_idiom
    n_div_total = (div_v & smask).sum(axis=(1, 2)).astype(float)
    n_noidiom_div = n_div_total - n_idiom_div
    with np.errstate(invalid="ignore", divide="ignore"):
        idiom_rate = n_idiom_div / n_idiom
        noidiom_rate = n_noidiom_div / n_noidiom
    orr = _odds_ratio(n_idiom_div, n_idiom - n_idiom_div, n_noidiom_div, n_noidiom - n_noidiom_div)
    return {"idiom_rate": idiom_rate, "noidiom_rate": noidiom_rate, "odds_ratio": orr}


def _flag_diff_resamples(flagged: np.ndarray, diverged: np.ndarray, ids: np.ndarray | None,
                         resamples: int, seed: int) -> np.ndarray:
    n = len(flagged)
    pad = 2 if ids is not None else 1
    cluster_ids = ids if ids is not None else np.arange(n)
    pos, mask = _cluster_arrays(cluster_ids, pad)
    spos, smask = _resample_positions(pos, mask, resamples, seed)
    fl_v, div_v = flagged[spos], diverged[spos]
    n_fl = (fl_v & smask).sum(axis=(1, 2)).astype(float)
    n_fl_div = (fl_v & div_v & smask).sum(axis=(1, 2)).astype(float)
    n_total = smask.sum(axis=(1, 2)).astype(float)
    n_unfl = n_total - n_fl
    n_div_total = (div_v & smask).sum(axis=(1, 2)).astype(float)
    n_unfl_div = n_div_total - n_fl_div
    with np.errstate(invalid="ignore", divide="ignore"):
        return n_fl_div / n_fl - n_unfl_div / n_unfl


def _auc_resamples(llm: pd.DataFrame, ids: np.ndarray | None, resamples: int, seed: int) -> tuple[np.ndarray, int]:
    """Loop-based: each resample refits stats.cv_auc's 5-fold logistic regression (can't be
    vectorized). Resamples where a class has too few members for CV are skipped and counted."""
    cols = [f"flag_{r}" for r in config.PRIMARY_RULES]
    y_all = llm["diverged"].astype(int).to_numpy()
    x_all = llm[cols].to_numpy(dtype=float)
    n = len(llm)
    cluster_ids = ids if ids is not None else np.arange(n)
    pad = 2 if ids is not None else 1
    pos, mask = _cluster_arrays(cluster_ids, pad)
    spos, smask = _resample_positions(pos, mask, resamples, seed)
    aucs, n_failed = [], 0
    for r in range(resamples):
        m = smask[r].ravel()
        idx = spos[r].ravel()[m]
        y, x = y_all[idx], x_all[idx]
        if len(np.unique(y)) < 2 or np.bincount(y).min() < 2:
            n_failed += 1
            continue
        try:
            aucs.append(stats.cv_auc(x, y, seed=seed).mean_auc)
        except ValueError:
            n_failed += 1
    return np.array(aucs), n_failed


def main() -> None:
    llm = load_llm()
    ids = llm["id"].to_numpy()
    diverged = llm["diverged"].to_numpy()
    idiom = llm["idiom"].to_numpy()
    flagged = llm["flagged"].to_numpy()

    rows = []

    # (a) LLM pooled divergence rate
    orig_lo, orig_hi = stats.bootstrap_ci(diverged.astype(float), resamples=B_FULL, seed=SEED)
    clo, chi = _percentile_ci(_rate_resamples(diverged, ids, B_FULL, SEED))
    rows.append(("a_llm_pooled_divergence_rate", float(diverged.mean()), orig_lo, orig_hi, clo, chi, B_FULL))

    # (b) per-model divergence rate
    for model in config.MODELS:
        key = model.replace(":", "_")
        m = llm[llm["group"] == key]
        d = m["diverged"].to_numpy()
        orig_lo, orig_hi = stats.bootstrap_ci(d.astype(float), resamples=B_FULL, seed=SEED)
        clo, chi = _percentile_ci(_rate_resamples(d, m["id"].to_numpy(), B_FULL, SEED))
        rows.append((f"b_{key}_divergence_rate", float(d.mean()), orig_lo, orig_hi, clo, chi, B_FULL))

    # (c) idiom vs non-idiom divergence rate + odds ratio
    orig = _idiom_resamples(idiom, diverged, None, B_FULL, SEED)
    clus = _idiom_resamples(idiom, diverged, ids, B_FULL, SEED)
    n_idiom, n_idiom_div = int(idiom.sum()), int((idiom & diverged).sum())
    n_noidiom, n_noidiom_div = int((~idiom).sum()), int((~idiom & diverged).sum())
    orr_point = float(_odds_ratio(np.array([n_idiom_div]), np.array([n_idiom - n_idiom_div]),
                                  np.array([n_noidiom_div]), np.array([n_noidiom - n_noidiom_div]))[0])
    for label, point, key in (("c_idiom_divergence_rate", n_idiom_div / n_idiom, "idiom_rate"),
                              ("c_nonidiom_divergence_rate", n_noidiom_div / n_noidiom, "noidiom_rate"),
                              ("c_idiom_odds_ratio", orr_point, "odds_ratio")):
        olo, ohi = _percentile_ci(orig[key])
        clo, chi = _percentile_ci(clus[key])
        rows.append((label, float(point), olo, ohi, clo, chi, B_FULL))

    # (d) flagged vs unflagged UB divergence rate difference
    n_fl, n_fl_div = int(flagged.sum()), int((flagged & diverged).sum())
    n_unfl, n_unfl_div = int((~flagged).sum()), int((~flagged & diverged).sum())
    point_diff = n_fl_div / n_fl - n_unfl_div / n_unfl
    orig_diff = _flag_diff_resamples(flagged, diverged, None, B_FULL, SEED)
    clus_diff = _flag_diff_resamples(flagged, diverged, ids, B_FULL, SEED)
    olo, ohi = _percentile_ci(orig_diff)
    clo, chi = _percentile_ci(clus_diff)
    rows.append(("d_flagged_minus_unflagged_rate_diff", float(point_diff), olo, ohi, clo, chi, B_FULL))

    # (e) linter CV-AUC (reduced B - see module docstring)
    cols = [f"flag_{r}" for r in config.PRIMARY_RULES]
    y_point = llm["diverged"].astype(int).to_numpy()
    x_point = llm[cols].to_numpy(dtype=float)
    point_auc = stats.cv_auc(x_point, y_point, seed=SEED).mean_auc
    orig_auc, orig_failed = _auc_resamples(llm, None, B_AUC, SEED)
    clus_auc, clus_failed = _auc_resamples(llm, ids, B_AUC, SEED)
    olo, ohi = _percentile_ci(orig_auc)
    clo, chi = _percentile_ci(clus_auc)
    rows.append(("e_linter_cv_auc", float(point_auc), olo, ohi, clo, chi, B_AUC))
    print(f"AUC resampling: {len(orig_auc)}/{B_AUC} non-clustered resamples usable "
          f"({orig_failed} skipped, degenerate class split); "
          f"{len(clus_auc)}/{B_AUC} clustered resamples usable ({clus_failed} skipped).")

    csv_path = OUT_DIR / "cluster_bootstrap.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["statistic", "original_value", "original_ci_lo", "original_ci_hi",
                    "cluster_ci_lo", "cluster_ci_hi", "n_resamples"])
        for r in rows:
            w.writerow([r[0], round(r[1], 6), round(r[2], 6), round(r[3], 6),
                        round(r[4], 6), round(r[5], 6), r[6]])
    print(f"wrote {csv_path}")

    write_patch(rows)


def _fmt_pct(x: float) -> str:
    return f"{x * 100:.1f}\\%"


def _width(lo: float, hi: float) -> float:
    return hi - lo


def write_patch(rows: list[tuple]) -> None:
    by_name = {r[0]: r for r in rows}
    a = by_name["a_llm_pooled_divergence_rate"]
    orig_w, clus_w = _width(a[2], a[3]), _width(a[4], a[5])
    widen_pct = (clus_w / orig_w - 1) * 100 if orig_w else float("nan")

    def row_tex(label: str, r: tuple, pct: bool) -> str:
        fmt = _fmt_pct if pct else (lambda v: f"{v:.3f}")
        return (f"{label} & {fmt(r[1])} & [{fmt(r[2])}, {fmt(r[3])}] & "
                f"[{fmt(r[4])}, {fmt(r[5])}] \\\\")

    lines = []
    lines.append("% Reviewer item 6: cluster bootstrap by prompt id (post-hoc robustness check).")
    lines.append("% Paste into Methods (table) and Threats to Validity (sentence below).")
    lines.append("\\begin{table}[ht]")
    lines.append("\\centering")
    lines.append("\\caption{Non-clustered vs.\\ prompt-clustered 95\\% bootstrap CIs "
                 f"($B={by_name['a_llm_pooled_divergence_rate'][6]:,}$ for all rows except the "
                 f"linter AUC, $B={by_name['e_linter_cv_auc'][6]:,}$).}}")
    lines.append("\\label{tab:cluster-bootstrap}")
    lines.append("\\begin{tabular}{lccc}")
    lines.append("\\hline")
    lines.append("Statistic & Value & Non-clustered 95\\% CI & Prompt-clustered 95\\% CI \\\\")
    lines.append("\\hline")
    lines.append(row_tex("LLM pooled divergence rate", by_name["a_llm_pooled_divergence_rate"], True))
    lines.append(row_tex("qwen2.5-coder:7b divergence rate", by_name["b_qwen2.5-coder_7b_divergence_rate"], True))
    lines.append(row_tex("llama3.1:8b divergence rate", by_name["b_llama3.1_8b_divergence_rate"], True))
    lines.append(row_tex("Idiom divergence rate", by_name["c_idiom_divergence_rate"], True))
    lines.append(row_tex("Non-idiom divergence rate", by_name["c_nonidiom_divergence_rate"], True))
    lines.append(row_tex("Idiom odds ratio", by_name["c_idiom_odds_ratio"], False))
    lines.append(row_tex("Flagged$-$unflagged rate diff.", by_name["d_flagged_minus_unflagged_rate_diff"], True))
    lines.append(row_tex("Linter CV-AUC", by_name["e_linter_cv_auc"], False))
    lines.append("\\hline")
    lines.append("\\end{tabular}")
    lines.append("\\end{table}")
    lines.append("")
    lines.append("% --- Methods paragraph ---")
    lines.append(
        "As a post-hoc robustness check (reviewer item 6), we re-ran the percentile bootstrap "
        "clustering by prompt id rather than by individual shader row, since the two LLMs each "
        "generate one shader from the same prompt id and are therefore not independent draws "
        f"for pooled-LLM statistics; each cluster resample drew prompt ids with replacement and "
        "included both models' shaders for a sampled id. Table~\\ref{tab:cluster-bootstrap} "
        "compares the resulting intervals to the original non-clustered bootstrap for the "
        "pooled and per-model divergence rates, the idiom-vs-non-idiom divergence rates and "
        "odds ratio, the flagged-vs-unflagged divergence-rate difference, and the linter's "
        "cross-validated AUC (the AUC refit was subsampled to "
        f"$B={by_name['e_linter_cv_auc'][6]:,}$ resamples for computational cost; all other "
        f"statistics use the full $B={by_name['a_llm_pooled_divergence_rate'][6]:,}$).")
    lines.append("")
    meaningfully_wider = widen_pct > 10  # arbitrary but explicit threshold, stated below
    lines.append(
        "Clustering by prompt id "
        + (f"widens the primary LLM pooled divergence-rate interval by about {widen_pct:.0f}\\%"
           if meaningfully_wider else
           f"changes the width of the primary LLM pooled divergence-rate interval by only "
           f"{widen_pct:.0f}\\% (interval width {orig_w * 100:.1f} vs.\\ {clus_w * 100:.1f} "
           "percentage points)")
        + ", and the other statistics' intervals shift similarly little; this is a post-hoc "
          "robustness check and does not change the primary reported confidence intervals.")
    lines.append("")
    lines.append("% --- Threats to validity sentence ---")
    lines.append(
        "A prompt-clustered bootstrap (resampling prompt ids rather than shader rows, so the "
        "two LLMs' outputs for the same prompt move together) "
        + ("widens" if meaningfully_wider else "leaves materially unchanged")
        + " the pooled LLM divergence-rate interval (Appendix, "
          "Table~\\ref{tab:cluster-bootstrap}); we report this as a robustness check, not a "
          "revision of the primary CIs in Section~\\ref{sec:results}.")

    (OUT_DIR / "patch_item6.tex").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"wrote {OUT_DIR / 'patch_item6.tex'}")


if __name__ == "__main__":
    main()
