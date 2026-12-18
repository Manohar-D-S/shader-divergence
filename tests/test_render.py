"""Harness tests (plan Section 7). Run per available backend."""
from __future__ import annotations

import numpy as np
import pytest

from sdiv.render import available_backends, get_renderer

SOLID = "void mainImage(out vec4 f, in vec2 p){ f = vec4(0.2, 0.4, 0.6, 1.0); }"
GRAD = "void mainImage(out vec4 f, in vec2 p){ vec2 uv = p / iResolution.xy; f = vec4(uv, 0.5, 1.0); }"
TIMEV = "void mainImage(out vec4 f, in vec2 p){ f = vec4(fract(iTime * 0.37), 0.0, 0.0, 1.0); }"
BAD = "void mainImage(out vec4 f, in vec2 p){ f = vec4(undefined_thing); }"
LOOP = ("void mainImage(out vec4 f, in vec2 p){ float a = 0.0;"
        " for (int i = 0; i >= 0; i += int(iTime > -1.0)) { a += 1e-9; if (a < -1.0) break; }"
        " f = vec4(a); }")
UB = "void mainImage(out vec4 f, in vec2 p){ vec3 n = normalize(vec3(0.0)); f = vec4(n * pow(-1.0, 0.5), 1.0); }"

BACKENDS = available_backends()
TIMES = (0.5, 2.0)
SIZE = (64, 64)
pytestmark = [pytest.mark.gpu, pytest.mark.browser]


@pytest.fixture(scope="module", params=BACKENDS)
def r(request):
    rr = get_renderer(request.param)
    yield rr
    rr.close()


def test_at_least_two_backends():
    assert len(BACKENDS) >= 2, BACKENDS


def test_solid_color_exact(r):
    res = r.render(SOLID, TIMES, SIZE)
    assert res.status == "ok", res.log
    px = res.frames[0][0, 0]
    assert tuple(px) == (51, 102, 153, 255)
    assert (res.frames[0] == px).all()


def test_iTime_dependence_and_determinism(r):
    a = r.render(TIMEV, TIMES, SIZE)
    b = r.render(TIMEV, TIMES, SIZE)
    assert not np.array_equal(a.frames[0], a.frames[1])
    for x, y in zip(a.frames, b.frames, strict=True):
        assert np.array_equal(x, y)


def test_compile_failure_reported(r):
    res = r.render(BAD, TIMES, SIZE)
    assert res.status == "compile_error"
    assert res.log


def test_frame_shape_dtype(r):
    res = r.render(GRAD, TIMES, SIZE)
    assert res.frames[0].shape == (64, 64, 4) and res.frames[0].dtype == np.uint8
    # top row first: bottom-left pixel has uv.y ~ 0 -> green small
    assert res.frames[0][-1, 0, 1] < 10 and res.frames[0][0, 0, 1] > 240


def test_gradient_across_backends():
    """Gate B: max abs diff <= 1/255 for fragCoord/iResolution gradient."""
    frames = {}
    for b in BACKENDS:
        rr = get_renderer(b)
        frames[b] = rr.render(GRAD, (0.5,), (256, 256)).frames[0].astype(int)
        rr.close()
    ref = frames[BACKENDS[0]]
    for b, f in frames.items():
        assert np.abs(f - ref).max() <= 1, b


@pytest.mark.slow
def test_timeout_survives(r):
    res = r.render(LOOP, (0.5,), (512, 512), timeout_s=5)
    assert res.status in ("timeout", "ok", "compile_error", "crash")
    # harness must survive and render the next shader
    nxt = r.render(SOLID, (0.5,), SIZE)
    assert nxt.status == "ok"


def test_known_ub_shader_recorded(r):
    """Not forced to pass a particular value: record NaN/Inf or divergence (plan Section 7)."""
    res = r.render(UB, (0.5,), SIZE)
    assert res.status == "ok"
    if res.nan is not None:
        print(r.name, "nan", res.nan, "inf", res.inf, "px", res.frames[0][0, 0])
