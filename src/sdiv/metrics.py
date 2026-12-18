"""Image-pair metrics and the divergence classifier."""
from __future__ import annotations

from dataclasses import dataclass

import numpy as np
from skimage.metrics import structural_similarity

from sdiv import config


@dataclass(frozen=True)
class PairMetrics:
    flip: float
    ssim: float
    pixel_frac: float  # fraction of pixels with any channel diff > threshold
    max_abs: int


def _check(a: np.ndarray, b: np.ndarray) -> None:
    if a.shape != b.shape:
        raise ValueError(f"shape mismatch {a.shape} vs {b.shape}")
    if a.dtype != np.uint8 or b.dtype != np.uint8:
        raise TypeError("images must be uint8")
    if a.ndim != 3 or a.shape[2] not in (3, 4):
        raise ValueError("expected HxWx3/4 array")


def pixel_frac(a: np.ndarray, b: np.ndarray, thresh: float = config.PIXEL_THRESHOLD) -> float:
    _check(a, b)
    d = np.abs(a[..., :3].astype(np.int16) - b[..., :3].astype(np.int16)).max(axis=2)
    return float((d > round(thresh * 255)).mean())


def mean_flip(a: np.ndarray, b: np.ndarray) -> float:
    import flip_evaluator as flip

    _check(a, b)
    # flip_evaluator requires LDR images as floats in [0, 1] (uint8 0-255 silently gives
    # wrong values; bug found in the 2026-11-30 audit, see DECISIONS.md)
    ref = np.ascontiguousarray(a[..., :3], dtype=np.float32) / 255.0
    tst = np.ascontiguousarray(b[..., :3], dtype=np.float32) / 255.0
    _, mean, _ = flip.evaluate(ref, tst, "LDR")
    return float(mean)


def pair_metrics(a: np.ndarray, b: np.ndarray, thresh: float = config.PIXEL_THRESHOLD) -> PairMetrics:
    _check(a, b)
    ssim = structural_similarity(a[..., :3], b[..., :3], channel_axis=2, data_range=255)
    mx = int(np.abs(a[..., :3].astype(np.int16) - b[..., :3].astype(np.int16)).max())
    return PairMetrics(mean_flip(a, b), float(ssim), pixel_frac(a, b, thresh), mx)


def count_nan_inf(frame: np.ndarray) -> tuple[int, int]:
    """Pixels (not channels) containing any NaN, any Inf in a float frame."""
    nan = int(np.isnan(frame).any(axis=-1).sum())
    inf = int(np.isinf(frame).any(axis=-1).sum())
    return nan, inf


def is_divergent(m: PairMetrics, flip_thr: float = config.FLIP_THRESHOLD,
                 frac_thr: float = config.PIXEL_FRACTION_THRESHOLD) -> bool:
    """Strictly greater-than on both criteria (PREREG definition)."""
    return m.flip > flip_thr or m.pixel_frac > frac_thr
