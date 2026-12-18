import numpy as np
import pytest

from sdiv.analysis import stats


def test_bootstrap_ci_coverage_nominal():
    """95% percentile bootstrap CI covers true p in roughly 95% of synthetic trials."""
    rng = np.random.default_rng(0)
    p, n, trials, hits = 0.3, 200, 200, 0
    for k in range(trials):
        x = rng.random(n) < p
        lo, hi = stats.bootstrap_ci(x, resamples=1000, seed=k)
        hits += lo <= p <= hi
    assert 0.90 <= hits / trials <= 0.99


def test_bootstrap_deterministic():
    x = np.array([1, 0, 1, 1, 0, 0, 1, 0])
    assert stats.bootstrap_ci(x, seed=5) == stats.bootstrap_ci(x, seed=5)


def test_two_proportion_known_value():
    # 60/100 vs 40/100: pooled z = 2.828..., two-sided p = 0.00468
    r = stats.two_proportion(60, 100, 40, 100)
    assert r.z == pytest.approx(2.8284, abs=1e-3)
    assert r.p == pytest.approx(0.00468, abs=1e-4)
    assert r.odds_ratio == pytest.approx(2.25, abs=1e-6)
    assert r.or_lo < 2.25 < r.or_hi


def test_fisher_used_for_small_counts():
    r = stats.two_proportion(3, 5, 0, 5)
    assert r.test == "fisher"


def test_holm_known_values():
    adj = stats.holm([0.01, 0.04, 0.03, 0.005])
    assert adj == pytest.approx([0.03, 0.06, 0.06, 0.02])


def test_auc_separable_and_random():
    y = np.array([0] * 50 + [1] * 50)
    assert stats.auc(y, y.astype(float)) == 1.0
    rng = np.random.default_rng(1)
    assert stats.auc(rng.integers(0, 2, 4000), rng.random(4000)) == pytest.approx(0.5, abs=0.03)


def test_cv_auc_separable():
    y = np.array([0] * 40 + [1] * 40)
    X = np.c_[y + np.random.default_rng(2).normal(0, 0.1, 80)]
    res = stats.cv_auc(X, y, seed=3)
    assert res.mean_auc > 0.95


def test_mcnemar_known():
    # b=10 (before div, after not), c=2: exact binomial two-sided p = 0.0386
    assert stats.mcnemar(10, 2) == pytest.approx(0.0386, abs=1e-3)
