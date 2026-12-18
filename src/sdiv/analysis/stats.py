"""Statistics for RQ1-RQ4: bootstrap CI, two-proportion / Fisher, Holm, AUC, McNemar."""
from __future__ import annotations

from dataclasses import dataclass

import numpy as np
from scipy import stats as st
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import roc_auc_score
from sklearn.model_selection import StratifiedKFold

from sdiv import config


def bootstrap_ci(x: np.ndarray, resamples: int = config.BOOTSTRAP_RESAMPLES,
                 seed: int = config.SEED, level: float = 0.95) -> tuple[float, float]:
    """Percentile bootstrap CI of the mean of a 0/1 (or numeric) sample."""
    x = np.asarray(x, dtype=float)
    if len(x) == 0:
        return (float("nan"), float("nan"))
    rng = np.random.default_rng(seed)
    means = x[rng.integers(0, len(x), (resamples, len(x)))].mean(axis=1)
    a = (1 - level) / 2
    return (float(np.quantile(means, a)), float(np.quantile(means, 1 - a)))


@dataclass(frozen=True)
class PropTest:
    test: str  # "z" or "fisher"
    z: float | None
    p: float
    odds_ratio: float
    or_lo: float
    or_hi: float


def two_proportion(k1: int, n1: int, k2: int, n2: int) -> PropTest:
    """Pooled two-proportion z-test; Fisher exact if any expected cell < 5.
    Odds ratio with Woolf (log) 95% CI; Haldane +0.5 correction when a cell is 0."""
    table = np.array([[k1, n1 - k1], [k2, n2 - k2]], dtype=float)
    expected = table.sum(1, keepdims=True) * table.sum(0, keepdims=True) / table.sum()
    a, b, c, d = table.ravel()
    if 0 in (a, b, c, d):
        a, b, c, d = a + 0.5, b + 0.5, c + 0.5, d + 0.5
    orr = (a * d) / (b * c)
    se = np.sqrt(1 / a + 1 / b + 1 / c + 1 / d)
    lo, hi = np.exp(np.log(orr) - 1.96 * se), np.exp(np.log(orr) + 1.96 * se)
    if (expected < 5).any():
        _, p = st.fisher_exact(table.astype(int))
        return PropTest("fisher", None, float(p), float(orr), float(lo), float(hi))
    p1, p2, pp = k1 / n1, k2 / n2, (k1 + k2) / (n1 + n2)
    z = (p1 - p2) / np.sqrt(pp * (1 - pp) * (1 / n1 + 1 / n2))
    return PropTest("z", float(z), float(2 * st.norm.sf(abs(z))), float(orr), float(lo), float(hi))


def holm(pvals: list[float]) -> list[float]:
    """Holm-Bonferroni adjusted p-values (monotone, capped at 1), original order."""
    p = np.asarray(pvals, dtype=float)
    order = np.argsort(p)
    m = len(p)
    adj = np.minimum(1.0, np.maximum.accumulate(p[order] * (m - np.arange(m))))
    out = np.empty(m)
    out[order] = adj
    return out.tolist()


def auc(y: np.ndarray, score: np.ndarray) -> float:
    return float(roc_auc_score(y, score))


@dataclass(frozen=True)
class CVResult:
    mean_auc: float
    fold_aucs: tuple[float, ...]
    oof_scores: np.ndarray


def cv_auc(X: np.ndarray, y: np.ndarray, seed: int = config.SEED, folds: int = 5) -> CVResult:
    """Stratified k-fold logistic regression; AUC per fold plus out-of-fold scores."""
    y = np.asarray(y)
    k = min(folds, int(np.bincount(y).min()))
    if k < 2:
        raise ValueError("need at least 2 examples of each class for CV")
    skf = StratifiedKFold(n_splits=k, shuffle=True, random_state=seed)
    oof = np.zeros(len(y))
    aucs = []
    for tr, te in skf.split(X, y):
        m = LogisticRegression(max_iter=1000).fit(X[tr], y[tr])
        oof[te] = m.predict_proba(X[te])[:, 1]
        aucs.append(roc_auc_score(y[te], oof[te]))
    return CVResult(float(np.mean(aucs)), tuple(float(a) for a in aucs), oof)


def mcnemar(b: int, c: int) -> float:
    """Exact McNemar (binomial) two-sided p for discordant counts b, c."""
    n = b + c
    if n == 0:
        return 1.0
    return float(min(1.0, 2 * st.binom.cdf(min(b, c), n, 0.5)))
