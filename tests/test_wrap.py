import pytest

from sdiv import wrap

SH = "void mainImage(out vec4 f, in vec2 p){ f = vec4(1.0); }"


@pytest.mark.parametrize("code,reason", [
    ("uniform sampler2D iChannel0; " + SH, "uses_iChannel"),
    ("void mainImage(out vec4 f,in vec2 p){ f=vec4(iMouse.xy,0,1);}", "uses_iMouse"),
    ("void mainImage(out vec4 f,in vec2 p){ f=texture(t,p);}", "uses_texture"),
    ("void main(){}", "no_mainImage"),
])
def test_prefilter_rejects(code, reason):
    assert wrap.prefilter(code) == reason


def test_prefilter_ignores_comments_and_accepts():
    assert wrap.prefilter("// iMouse not used\n" + SH) is None


def test_wrapper_differences_exactly_documented():
    gl, es = wrap.wrap(SH, "gl"), wrap.wrap(SH, "essl")
    assert gl.startswith("#version 330 core\n")
    assert es.startswith("#version 300 es\nprecision highp float;\nprecision highp int;\n")
    assert gl.removeprefix(wrap.GL_HEADER) == es.removeprefix(wrap.ESSL_HEADER)
    assert "vec4(_c.rgb, 1.0)" in gl


def test_unknown_backend():
    with pytest.raises(ValueError):
        wrap.wrap(SH, "vulkan")


@pytest.mark.parametrize("decl", [
    "uniform float iTime;",
    "uniform vec3 iResolution;",
    "uniform  vec3  iResolution ;",
    "uniform int iFrame;",
    "uniform highp float iTime;",
    "uniform float iTime; uniform vec3 iResolution;",
])
def test_strip_shadertoy_uniform_redeclarations(decl):
    out = wrap.strip_builtin_uniforms(decl + "\n" + SH)
    assert "uniform" not in out
    assert SH in out


def test_strip_keeps_other_uniforms_and_line_count():
    src = "uniform float iTime;\nuniform float myParam;\n" + SH
    out = wrap.strip_builtin_uniforms(src)
    assert "myParam" in out and "iTime" not in out
    assert out.count("\n") == src.count("\n")  # line numbers preserved for compile logs


def test_wrap_applies_strip():
    assert wrap.wrap("uniform float iTime;\n" + SH, "gl").count("uniform float iTime;") == 1


@pytest.mark.parametrize("decl", ["out vec4 fragColor;", "layout(location = 0) out vec4 fragColor;",
                                  "  out highp vec4 outColor ;"])
def test_strip_global_fragment_outputs(decl):
    src = decl + "\n" + SH
    out = wrap.strip_builtin_uniforms(src)
    assert "out vec4 f" in out  # mainImage's own out parameter untouched
    assert out.count("\n") == src.count("\n")
    assert out.split("\n")[0].strip() == ""


def test_wrapper_v2_defines_hw_performance_and_v1_is_unchanged():
    v1 = wrap.wrap(SH, "gl")
    assert v1 == wrap.wrap(SH, "gl", version="v1")
    assert "HW_PERFORMANCE" not in v1
    for kind in ("gl", "essl"):
        v2 = wrap.wrap(SH, kind, version="v2")
        assert "#define HW_PERFORMANCE 1\n" in v2
        assert v2.replace("#define HW_PERFORMANCE 1\n", "") == wrap.wrap(SH, kind)


def test_wrapper_unknown_version():
    with pytest.raises(ValueError):
        wrap.wrap(SH, "gl", version="v9")
