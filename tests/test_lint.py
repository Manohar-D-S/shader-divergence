import pytest
from hypothesis import given, settings
from hypothesis import strategies as st

from sdiv.lint import lint
from sdiv.lint.rules import ALL_RULES


def L(body: str, pre: str = "") -> str:
    return f"{pre}\nvoid mainImage(out vec4 c, in vec2 p) {{\n{body}\n}}"


# rule id -> (positives, negatives, edges)  edges = (src, expect_flag)
CASES = {
    "UB01_POW_NEG_BASE": (
        ["float a = pow(p.x - 0.5, 2.0);", "float a = pow(sin(iTime), 0.5);",
         "float a = pow(p.x * -1.0, 3.0);", "float a = pow(dot(p, p) - 1.0, 0.5);"],
        ["float a = pow(abs(p.x), 2.0);", "float a = pow(max(p.x, 0.0), 2.0);",
         "float a = pow(2.0, p.x);", "float a = pow(clamp(p.x, 0.0, 1.0), 2.0);",
         "float a = pow(exp(p.x), 2.0);"],
        [("float a = pow(p.x * p.x, 1.5);", False),
         ("// pow(p.x, 2.0)\nfloat a = 1.0; /* pow(p.y, 2.0) */", False)],
    ),
    "UB02_NORMALIZE_ZERO": (
        ["vec3 v = normalize(vec3(p, 0.0) - vec3(0.5));", "vec2 v = normalize(p - 0.5);",
         "vec3 v = normalize(vec3(0.0));", "vec2 v = normalize(p.xy - iResolution.xy);"],
        ["vec3 v = normalize(vec3(p, 1.0));", "vec2 v = normalize(p + 0.0001);",
         "vec3 v = normalize(vec3(0.0, 1.0, 0.0));", "vec2 v = normalize(max(p, 0.001));"],
        [("vec3 v = normalize(vec3(p.x, p.y, 1.0)).xyz;", False),
         ("vec3 v = normalize(( vec3(1.0, 2.0, 3.0) ));", False)],
    ),
    "UB03_DIV_BY_VAR": (
        ["float a = 1.0 / p.x;", "float a = 1.0 / (p.x - 0.5);", "vec2 a = p / sin(iTime);",
         "float a = 1.0 / length(p - 0.5);"],
        ["float a = 1.0 / 2.0;", "float a = 1.0 / max(p.x, 0.001);", "float a = 1.0 / (p.x + 0.001);",
         "vec2 a = p / iResolution.xy;", "float a = 1.0 / (abs(p.x) + 1e-4);"],
        [("float a = p.x / K;", False),
         ("float a = 1.0; // 1.0 / p.x\n", False)],
    ),
    "UB04_DOMAIN_SQRT_LOG": (
        ["float a = sqrt(p.x - 0.5);", "float a = log(p.x);", "float a = log2(sin(iTime));",
         "float a = inversesqrt(p.x - 1.0);"],
        ["float a = sqrt(abs(p.x));", "float a = sqrt(dot(p, p));", "float a = log(p.x * p.x + 1.0);",
         "float a = log(max(p.x, 0.001));", "float a = sqrt(2.0);"],
        [("float a = sqrt(max(p.x - 0.5, 0.0));", False),
         ("float a = sqrt(p.x); // fine", True)],
    ),
    "UB05_DOMAIN_ACOS_ASIN": (
        ["float a = acos(p.x);", "float a = asin(p.x * 2.0);", "float a = acos(dot(p, p));",
         "float a = asin(p.x - p.y);"],
        ["float a = acos(clamp(p.x, -1.0, 1.0));", "float a = acos(0.5);", "float a = acos(-1.);", "float a = asin(sin(p.x));",
         "float a = acos(min(max(p.x, -1.0), 1.0));"],
        [("float a = acos(clamp(p.x, -2.0, 2.0));", True),
         ("float a = acos(max(min(p.x, 1.0), -1.0));", False)],
    ),
    "UB06_ATAN_ZERO": (
        ["float a = atan(p.y, p.x);", "float a = atan(p.y - 0.5, p.x - 0.5);",
         "float a = atan(sin(iTime), cos(iTime));", "float a = atan(p.y * 2.0, p.x);"],
        ["float a = atan(p.y);", "float a = atan(p.y, 1.0);", "float a = atan(p.y, p.x + 1.0);",
         "float a = atan(1.0, p.x);"],
        [("float a = atan(p.y, 0.0);", True), ("float a = atan(p.y, -2.0);", False)],
    ),
    "UB07_UNINIT_LOCAL": (
        ["float a; c = vec4(a);", "vec3 v; v.x += 1.0;", "float a, b; b = 1.0; c = vec4(a);",
         "float a; float b = a * 2.0;"],
        ["float a; a = 1.0; c = vec4(a);", "vec3 v; v.xy = p; v.z = 0.0;", "float a = 1.0; c = vec4(a);",
         "float a; a = p.x; float b = a;"],
        [("float a; if (p.x > 0.0) { a = 1.0; } c = vec4(0.0);", False),
         ("vec4 p1, p2; hit(p, p1, p2); c = p1 + p2;", False),
         ("vec4 col; col = vec4(1.0); c = col;", False)],
    ),
    "UB08_MOD_NEG": (
        # GLSL float mod() is defined for negatives (x - y*floor(x/y)); only int % is undefined
        ["int a = 5; int b = a % 3;", "int b = int(p.x) % 4;", "int b = (int(p.x) - 8) % 3;",
         "ivec2 q = ivec2(p); int b = q.x % 2;"],
        ["float a = mod(p.x - 0.5, 1.0);", "float a = mod(-p.x, 2.0);", "int b = 7 % 3;",
         "float a = mod(sin(iTime), 1.0);"],
        [("int b = abs(int(p.x)) % 3;", True), ("uint b = uint(p.x) % 3u;", True)],
    ),
    "UB09_ARRAY_OOB": (
        ["float arr[4]; int i = int(p.x); float a = arr[i];",
         "float arr[4]; float a = arr[int(iTime)];",
         "vec3 cols[3]; int k = int(p.y); vec3 a = cols[k + 1];",
         "float arr[2]; float a = arr[int(p.x * 3.0)];"],
        ["float arr[4]; float a = arr[2];", "float arr[4]; for (int i = 0; i < 4; i++) { float a = arr[i]; }",
         "float arr[4]; int i = int(p.x); float a = arr[clamp(i, 0, 3)];",
         "float arr[4]; int i = int(p.x); float a = arr[i % 4];"],
        [("float arr[4]; float a = arr[min(int(p.x), 3)];", False),
         ("float arr[4]; for (int i = 0; i < N; i++) { float a = arr[i]; }", True)],
    ),
    "UB10_INT_OVERFLOW_HASH": (
        ["int h = int(p.x) * 1664525;", "int h = int(p.x) * 1103515245;", "uint h = uint(p.x * 100000.0);",
         "int h = 73856093 * int(p.y);"],
        ["int h = int(p.x) * 7;", "float h = p.x * 43758.5453;", "int h = int(p.x) + 3;",
         "uint h = uint(p.x);", "uint h = uint(p.x) * 1664525u + 1013904223u;"],
        [("float h = fract(sin(p.x) * 43758.5453);", False), ("int h = int(p.x) << 3;", False)],
    ),
    "UB11_NONCONST_LOOP": (
        ["for (int i = 0; i < int(iTime); i++) { }", "int n = int(p.x); for (int i = 0; i < n; i++) { }",
         "float t = iTime; while (t > 0.0) { t -= 1.0; }", "for (int i = 0; i < int(p.x) + 3; i++) { }"],
        ["for (int i = 0; i < 8; i++) { }", "for (int i = 0; i < N; i++) { }",
         "for (int i = 0; i <= 16; i++) { }", "for (int i = 0; i < 100; ++i) { }"],
        [("for (int i = 0; i < K; i++) { }", False), ("for (;;) { }", True)],
    ),
    "UB12_SMOOTHSTEP_EDGES": (
        ["float a = smoothstep(0.004, 0.002, p.x);", "float a = smoothstep(1.0, 0.0, p.x);",
         "float a = smoothstep(0.5, 0.5, p.x);", "float a = smoothstep(0.1, -0.1, p.x);"],
        ["float a = smoothstep(0.002, 0.004, p.x);", "float a = smoothstep(0.0, 1.0, p.x);",
         "float a = smoothstep(-0.1, 0.1, p.x);", "float a = smoothstep(p.x, p.y, 0.5);"],
        [("const float E0 = 0.3;\nfloat a = smoothstep(E0, 0.1, p.x);", True),
         ("float a = smoothstep((0.1), (0.2), abs(p.x));", False)],
    ),
}
PRE = "const int N = 8;\n#define K 4.0\n"


def ids(src: str) -> list[str]:
    return [f.rule_id for f in lint(src)]


@pytest.mark.parametrize("rid", CASES)
def test_positive(rid):
    for body in CASES[rid][0]:
        assert rid in ids(L(body, PRE)), body


@pytest.mark.parametrize("rid", CASES)
def test_negative(rid):
    for body in CASES[rid][1]:
        assert rid not in ids(L(body, PRE)), body


@pytest.mark.parametrize("rid", CASES)
def test_edges(rid):
    for body, expect in CASES[rid][2]:
        assert (rid in ids(L(body, PRE))) == expect, body


def test_all_rules_covered():
    assert {r.id for r in ALL_RULES} == set(CASES)


def test_line_and_snippet():
    src = "void mainImage(out vec4 c, in vec2 p) {\n  float a = 1.0;\n  float b = pow(p.x - 1.0, 2.0);\n}"
    fl = [f for f in lint(src) if f.rule_id == "UB01_POW_NEG_BASE"]
    assert len(fl) == 1 and fl[0].line == 3 and fl[0].snippet.startswith("pow (")


def test_deterministic():
    src = L("float a = pow(p.x, 2.0) / p.y; vec3 v = normalize(vec3(p, 0.0) - vec3(0.5));")
    assert lint(src) == lint(src)


TOKS = ["pow", "normalize", "(", ")", "{", "}", "[", "]", ",", ";", "/", "%", "for", "while", "float",
        "vec3", "mod", "1.0", "0", "x", "p", "atan", "sqrt", "acos", "=", "-", "+", "*", "int", "#", "\"",
        "//", "/*", "\n", "iTime"]


@settings(max_examples=300, deadline=None)
@given(st.lists(st.sampled_from(TOKS), max_size=60))
def test_never_crashes_on_token_soup(toks):
    lint(" ".join(toks))


@settings(max_examples=200, deadline=None)
@given(st.text(max_size=200))
def test_never_crashes_on_text(s):
    lint(s)


@settings(max_examples=100, deadline=None)
@given(st.integers(0, 300))
def test_truncated_real_shader(n):
    src = L("float a = pow(p.x, 2.0) / (p.y - 1.0); vec3 v = normalize(vec3(p, 0.0)); for(int i=0;i<4;i++){a+=sqrt(a);}")
    lint(src[:n])
