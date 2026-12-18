import numpy as np
import pytest

from sdiv import metrics as m


def img(v=100):
    return np.full((64, 64, 4), v, np.uint8)


def test_identical():
    pm = m.pair_metrics(img(), img())
    assert pm.flip == 0 and pm.ssim == pytest.approx(1.0) and pm.pixel_frac == 0 and pm.max_abs == 0


def test_patch_fraction():
    a, b = img(), img()
    b[:16, :16, :3] += 10  # 16*16/64*64 = 6.25%
    assert m.pixel_frac(a, b) == pytest.approx(256 / 4096)
    assert m.pair_metrics(a, b).max_abs == 10


def test_symmetry():
    a, b = img(), img()
    b[:8] += 20
    assert m.pixel_frac(a, b) == m.pixel_frac(b, a)
    assert m.pair_metrics(a, b).max_abs == m.pair_metrics(b, a).max_abs


def test_errors():
    with pytest.raises(ValueError):
        m.pixel_frac(img(), np.zeros((32, 32, 4), np.uint8))
    with pytest.raises(TypeError):
        m.pixel_frac(img().astype(np.float32), img().astype(np.float32))


def test_nan_inf_counter():
    f = np.zeros((4, 4, 4), np.float32)
    f[0, 0, 0] = np.nan
    f[1, 1, :] = np.nan  # same pixel counted once
    f[2, 2, 1] = np.inf
    f[3, 3, 0] = -np.inf
    assert m.count_nan_inf(f) == (2, 2)


def test_divergence_boundaries():
    assert not m.is_divergent(m.PairMetrics(0.02, 1.0, 0.01, 0))  # strictly greater
    assert m.is_divergent(m.PairMetrics(0.0201, 1.0, 0.0, 0))
    assert m.is_divergent(m.PairMetrics(0.0, 1.0, 0.0101, 0))


def test_flip_scale_inverted_image_is_large():
    """Regression: flip_evaluator needs LDR in [0, 1]; uint8 0-255 input gave ~0.04 here."""
    import numpy as np

    from sdiv.metrics import mean_flip

    rng = np.random.default_rng(0)
    a = rng.integers(0, 256, (64, 64, 4), dtype=np.uint8)
    a[..., 3] = 255
    b = a.copy()
    b[..., :3] = 255 - a[..., :3]
    assert mean_flip(a, b) > 0.4
