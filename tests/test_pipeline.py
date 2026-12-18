import pandas as pd

from sdiv.pipeline import outcomes


def _rows(statuses: dict[str, str], nondet: bool = False) -> pd.DataFrame:
    return pd.DataFrame([{"group": "g", "id": "s", "backend": b, "t": 0.5, "status": s,
                          "nondeterministic": nondet, "nan": 0, "inf": 0}
                         for b, s in statuses.items()])


def _pairs(flip: float, frac: float) -> pd.DataFrame:
    return pd.DataFrame([{"group": "g", "id": "s", "t": 0.5, "pair": "A|B", "flip": flip,
                          "ssim": 1.0, "pixel_frac": frac, "max_abs": 0}])


def test_identical_not_diverged():
    o = outcomes(_rows({"A": "ok", "B": "ok"}), _pairs(0.0, 0.0)).iloc[0]
    assert not o.diverged and not o.compile_mismatch


def test_flip_boundary_strict():
    assert not outcomes(_rows({"A": "ok", "B": "ok"}), _pairs(0.02, 0.0)).iloc[0].diverged
    assert outcomes(_rows({"A": "ok", "B": "ok"}), _pairs(0.0201, 0.0)).iloc[0].diverged


def test_pixel_fraction_boundary_strict():
    assert not outcomes(_rows({"A": "ok", "B": "ok"}), _pairs(0.0, 0.01)).iloc[0].diverged
    assert outcomes(_rows({"A": "ok", "B": "ok"}), _pairs(0.0, 0.0101)).iloc[0].diverged


def test_compile_mismatch_separate_from_divergence():
    o = outcomes(_rows({"A": "ok", "B": "compile_error"}), pd.DataFrame()).iloc[0]
    assert o.compile_mismatch and not o.diverged


def test_nondeterminism_flagged():
    assert outcomes(_rows({"A": "ok", "B": "ok"}, nondet=True), _pairs(0, 0)).iloc[0].nondeterministic
