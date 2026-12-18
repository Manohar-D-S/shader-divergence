import json

import pandas as pd
import pytest

from sdiv.analysis.divergence import _rp, compute_numbers

RULES = ("UB02_NORMALIZE_ZERO", "UB12_SMOOTHSTEP_EDGES")


def _fixture() -> tuple[pd.DataFrame, pd.DataFrame]:
    rows = []
    for g, n_div, n_ok, flag_div in (("m1", 2, 4, 2), ("human", 1, 4, 1)):
        for k in range(n_ok):
            div = k < n_div
            rows.append({"group": g, "id": f"{g}{k}", "diverged": div, "compile_mismatch": False,
                         "all_failed": False, "nondeterministic": False, "category": "c",
                         "is_control": False,
                         "flag_UB02_NORMALIZE_ZERO": int(div and k < flag_div),
                         "flag_UB12_SMOOTHSTEP_EDGES": 0})
    rows.append({"group": "m1", "id": "m1x", "diverged": False, "compile_mismatch": True,
                 "all_failed": False, "nondeterministic": False, "category": "c",
                 "is_control": False, "flag_UB02_NORMALIZE_ZERO": 0,
                 "flag_UB12_SMOOTHSTEP_EDGES": 0})
    out = pd.DataFrame(rows)
    out["n_primary"] = out[[f"flag_{r}" for r in RULES]].sum(axis=1)
    pairs = pd.DataFrame([{"group": "m1", "id": "m10", "t": 0.5, "pair": "A|C-sw", "flip": 0.5,
                           "ssim": 0.5, "pixel_frac": 0.5, "max_abs": 9}])
    return out, pairs


def test_rq1_rates_exclude_compile_mismatch():
    n = compute_numbers(*_fixture(), rules=RULES, resamples=200)
    assert n["rq1"]["m1"]["n_valid"] == 4
    assert n["rq1"]["m1"]["rate"] == pytest.approx(0.5)
    assert n["rq1"]["m1"]["compile_mismatch"] == 1
    assert n["rq1"]["human"]["rate"] == pytest.approx(0.25)


def test_rq2_flag_rates():
    n = compute_numbers(*_fixture(), rules=RULES, resamples=200)
    assert n["rq2"]["llm_flag_rate"] == pytest.approx(2 / 5)
    assert n["rq2"]["human_flag_rate"] == pytest.approx(1 / 4)


def test_reproducible_json():
    a = json.dumps(compute_numbers(*_fixture(), rules=RULES, resamples=200), sort_keys=True)
    b = json.dumps(compute_numbers(*_fixture(), rules=RULES, resamples=200), sort_keys=True)
    assert a == b


def test_rp_does_not_round_tiny_pvalues_to_zero():
    # _r's fixed 6-decimal rounding collapsed p=1.36e-10 to 0.0, displaying as "<10^-15";
    # _rp must preserve it to 3 significant figures instead.
    assert _rp(1.3601e-10) == pytest.approx(1.36e-10)
    assert _rp(0.0) == 0.0
    assert _rp(None) is None
