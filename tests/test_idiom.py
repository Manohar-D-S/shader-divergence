"""Sin-hash idiom detector (PREREG v2: P1 fract-wrapped, P2 bare large-constant sin/cos)."""
import pytest

from sdiv.idiom import find_idioms, uses_sin_hash

MAIN = "\nvoid mainImage(out vec4 c, in vec2 p) { c = vec4(1.0); }"

POSITIVE = [
    "float h(vec2 p){ return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }",
    "float h(float n){ return fract(sin(n) * 43758.5453123); }",
    "vec2 h(vec2 p){ return fract(sin(vec2(dot(p,vec2(127.1,311.7)), dot(p,vec2(269.5,183.3))))*43758.5453); }",
    "float h(vec2 p){ return fract(1e4 * sin(17.0 * p.x + p.y * 0.1)); }",
    "#define HASH(p) fract(sin(p) * 43758.5)",
    "vec2 o = vec2(sin(iTime + dot(g, vec2(12.9898, 78.233)) * 43758.5453), 0.0);",  # P2 variant
    "float h(vec2 p){ return fract(cos(dot(p, vec2(12.9, 78.2))) * 43758.5); }",
    "float h(float n){ return fract(sin(n)*753.5453123); }",           # P1 multiplier >= 100
    "vec3 d = fract(sin(p.x*vec3(13,1,11)+p.y*vec3(1,7,5))*158.391832)/255.0;",
]
NEGATIVE = [
    "float w = sin(iTime * 2.0) * 0.5 + 0.5;",
    "float f = fract(p.x * 10.0);",
    "float s = sin(p.x * 100.0);",            # 100 < 1000
    "float h = fract(p.x * 43758.5453);",     # no sin
    "// fract(sin(x) * 43758.5453)\nfloat a = 1.0;",
    "uint h = uint(p.x) * 1664525u;",
    "float w = fract(sin(iTime) * 10.0);",    # P1 multiplier < 100
    "float v = sin(p.x * 500.0);",            # P2 needs >= 1000
]


@pytest.mark.parametrize("src", POSITIVE)
def test_detects_idiom(src):
    assert uses_sin_hash(src + MAIN), src


@pytest.mark.parametrize("src", NEGATIVE)
def test_no_false_positive(src):
    assert not uses_sin_hash(src + MAIN), src


def test_find_reports_spans_inside_source():
    src = "float h(vec2 p){ return fract(sin(dot(p, vec2(1.0, 2.0))) * 43758.5453); }" + MAIN
    spans = find_idioms(src)
    assert len(spans) == 1
    s, e, kind = spans[0]
    assert kind == "P1" and src[s:e].startswith("fract(") and src[s:e].endswith(")")


def test_never_crashes_on_garbage():
    for g in ("fract(", "sin(((", "fract(sin(", "", "))))", "fract(sin(x)*"):
        uses_sin_hash(g)
