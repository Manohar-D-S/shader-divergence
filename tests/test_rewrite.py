"""H1 scripted rewrites (PREREG v2): (b) range-reduced, (c) sine-free integer hash,
(d) whole-shader sine-free (post-hoc, added after (c) failed to confirm H1)."""
import re

import pytest

from sdiv.idiom import uses_sin_hash
from sdiv.rewrite import (
    HELPERS,
    quantized_hash,
    quantized_hash_k,
    range_reduce,
    sine_free,
    sine_free_whole,
)

MAIN = "\nvoid mainImage(out vec4 c, in vec2 p) { c = vec4(h(p)); }"
P1 = "float h(vec2 p){ return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }" + MAIN
P1_VEC = ("vec2 h2(vec2 p){ return fract(sin(vec2(dot(p,vec2(127.1,311.7)), dot(p,vec2(269.5,183.3))))"
          "*43758.5453); }" + MAIN)
P2 = "float h(vec2 g){ return sin(1.0 + dot(g, vec2(12.9898, 78.233)) * 43758.5453); }" + MAIN
PLAIN = "float h(vec2 p){ return sin(p.x * 3.0); }" + MAIN


def test_range_reduce_wraps_sin_argument():
    out = range_reduce(P1)
    assert "sin(mod(dot(p, vec2(12.9898, 78.233)), 6.28318530718))" in out
    assert out.count("43758.5453") == 1  # multiplier untouched


def test_range_reduce_p2():
    assert "sin(mod(1.0 + dot(g, vec2(12.9898, 78.233)) * 43758.5453, 6.28318530718))" in range_reduce(P2)


def test_sine_free_p1_replaces_idiom_with_hash_of_same_argument():
    out = sine_free(P1)
    assert "_sdiv_hash(dot(p, vec2(12.9898, 78.233)))" in out
    assert "sin(" not in out.split("void mainImage")[0].replace(HELPERS, "")
    assert not uses_sin_hash(out)
    assert out.startswith(HELPERS)


def test_sine_free_p1_vector_argument():
    out = sine_free(P1_VEC)
    assert "_sdiv_hash(vec2(dot(p,vec2(127.1,311.7)), dot(p,vec2(269.5,183.3))))" in out


def test_sine_free_p2_keeps_signed_range():
    out = sine_free(P2)
    assert "(2.0 * _sdiv_hash(1.0 + dot(g, vec2(12.9898, 78.233)) * 43758.5453) - 1.0)" in out


def test_no_idiom_means_no_change():
    assert range_reduce(PLAIN) == PLAIN
    assert sine_free(PLAIN) == PLAIN


def test_quantized_hash_floors_the_idiom_argument():
    out = quantized_hash(P1)
    assert "_sdiv_hash(floor(dot(p, vec2(12.9898, 78.233))))" in out
    assert not uses_sin_hash(out)
    assert out.startswith(HELPERS)


def test_quantized_hash_p2_keeps_signed_range():
    out = quantized_hash(P2)
    assert "(2.0 * _sdiv_hash(floor(1.0 + dot(g, vec2(12.9898, 78.233)) * 43758.5453)) - 1.0)" in out


def test_quantized_hash_vector_argument():
    out = quantized_hash(P1_VEC)
    assert "_sdiv_hash(floor(vec2(dot(p,vec2(127.1,311.7)), dot(p,vec2(269.5,183.3)))))" in out


def test_quantized_hash_no_idiom_means_no_change():
    assert quantized_hash(PLAIN) == PLAIN


def test_quantized_hash_k_at_k1_is_equivalent_to_quantized_hash():
    # Textually different (floor((X) * 1.0) / 1.0) vs floor(X)) but the same value for
    # every finite X: 1.0 is exact in float32, so *1.0 and /1.0 are both no-ops.
    out = quantized_hash_k(P1, 1.0)
    assert "_sdiv_hash((floor((dot(p, vec2(12.9898, 78.233))) * 1.0) / 1.0))" in out
    assert not uses_sin_hash(out)


def test_quantized_hash_k_scales_the_grid():
    out = quantized_hash_k(P1, 4.0)
    assert "_sdiv_hash((floor((dot(p, vec2(12.9898, 78.233))) * 4.0) / 4.0))" in out


def test_quantized_hash_k_rejects_nonpositive():
    with pytest.raises(ValueError, match="k must be > 0"):
        quantized_hash_k(P1, 0.0)
    with pytest.raises(ValueError, match="k must be > 0"):
        quantized_hash_k(P1, -1.0)


def test_helpers_overload_all_float_widths():
    for t in ("float", "vec2", "vec3", "vec4"):
        assert f"{t} _sdiv_hash({t} x)" in HELPERS


def test_sine_free_whole_removes_idiom_and_bare_trig():
    src = ("float h(vec2 p){ return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453)"
           " + sin(p.x * 3.0) + cos(p.y); }") + MAIN
    out = sine_free_whole(src)
    assert not re.search(r"\b(sin|cos)\s*\(", out[len(HELPERS):])  # none left in the body
    assert "_sdiv_hash(dot(p, vec2(12.9898, 78.233)))" in out  # idiom kept its [0,1) form
    assert "(2.0 * _sdiv_hash(p.x * 3.0) - 1.0)" in out  # bare sin kept its [-1,1] form
    assert "(2.0 * _sdiv_hash(p.y) - 1.0)" in out
    assert not uses_sin_hash(out)


def test_sine_free_whole_no_trig_means_no_change():
    plain = "float h(vec2 p){ return dot(p, p); }" + MAIN
    assert sine_free_whole(plain) == plain


def test_sine_free_whole_handles_nested_trig():
    src = "float h(float x){ return sin(cos(x)); }" + MAIN
    out = sine_free_whole(src)
    assert not re.search(r"\b(sin|cos)\s*\(", out[len(HELPERS):])


def test_sine_free_whole_keeps_rotation_pairs_orthogonal():
    # mat2(cos(a), sin(a), -sin(a), cos(a)): a rotation-matrix macro seen in the H1 corpus.
    # Hashing each call independently gives cos(a) == sin(a) (same pure function, same
    # input), i.e. mat2(k, k, -k, k): det = 2k^2, not a rotation, which blew up raymarching
    # (found 2026-12, 3/56 shaders). All four calls must route through the same _sdiv_rot2(a)
    # so the (c, s) pair stays shared and c^2 + s^2 == 1.
    src = "mat2 rot(float a){ return mat2(cos(a), sin(a), -sin(a), cos(a)); }" + MAIN
    out = sine_free_whole(src)
    assert not re.search(r"\b(sin|cos)\s*\(", out[len(HELPERS):])
    assert out.count("_sdiv_rot2(a)") == 4
    assert "_sdiv_rot2(a).x" in out and "_sdiv_rot2(a).y" in out
    assert "_sdiv_rot2(float x)" in out  # helper present


def test_sine_free_whole_drops_const_when_initializer_calls_helper():
    # const mat2 rotSome = ROT(1.0); compiles in GLSL because cos/sin of a literal is a
    # constant expression. _sdiv_hash/_sdiv_rot2 are real function calls, never constant,
    # so the same declaration keeps "const" only if we strip it.
    src = "const mat2 rotSome = mat2(cos(1.0), sin(1.0), -sin(1.0), cos(1.0));" + MAIN
    out = sine_free_whole(src)
    assert "const mat2 rotSome" not in out
    assert "mat2 rotSome = mat2(_sdiv_rot2(1.0)" in out


def test_sine_free_whole_drops_const_through_tainted_macro():
    # ROT(a)'s #define gets rewritten (it contains a genuine cos(a)/sin(a) pair), but a USE
    # site "ROT(1.0)" never literally contains "_sdiv_rot2(" until GLSL expands the macro -
    # invisible to this text-level rewrite - so the const-drop must also recognize a call to
    # a macro whose own definition was tainted, not just a direct helper call.
    src = ("#define ROT(a) mat2(cos(a), sin(a), -sin(a), cos(a))\n"
           "const mat2 rotSome = ROT(1.0);") + MAIN
    out = sine_free_whole(src)
    assert "const mat2 rotSome" not in out
    assert "mat2 rotSome = ROT(1.0)" in out


def test_sine_free_whole_keeps_const_param_qualifier():
    # "const in" is a parameter qualifier, not a declaration with an initializer (GLSL has
    # no default parameter values) - must not be touched even though the body calls a hash.
    src = "float h(const in float x){ return sin(x); }" + MAIN
    out = sine_free_whole(src)
    assert "const in float x" in out


def test_sine_free_whole_uncoupled_calls_use_plain_hash():
    # Different arguments: not a pair, each hashed independently as before.
    src = "float h(vec2 p){ return sin(p.x) + cos(p.y); }" + MAIN
    out = sine_free_whole(src)
    assert "_sdiv_rot2" not in out
    assert "(2.0 * _sdiv_hash(p.x) - 1.0)" in out
    assert "(2.0 * _sdiv_hash(p.y) - 1.0)" in out
