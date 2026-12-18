"""Shadertoy mainImage -> per-backend GLSL, plus pre-filter.

Documented differences between wrappers (snapshot-tested):
  * GL  (native GPU, Mesa llvmpipe): `#version 330 core`, no default precision qualifiers.
  * ESSL (Chromium/ANGLE WebGL2):    `#version 300 es` + `precision highp float; precision highp int;`
Everything else (uniforms, main(), alpha forced to 1.0) is identical.
"""
from __future__ import annotations

import re

_COMMON = """\
uniform float iTime;
uniform vec3 iResolution;
uniform int iFrame;
out vec4 _sdiv_out;
"""
_MAIN = """
void main() {
    vec4 _c = vec4(0.0, 0.0, 0.0, 1.0);
    mainImage(_c, gl_FragCoord.xy);
    _sdiv_out = vec4(_c.rgb, 1.0);
}
"""
GL_HEADER = "#version 330 core\n"
ESSL_HEADER = "#version 300 es\nprecision highp float;\nprecision highp int;\n"

REJECT_PATTERNS = {
    "uses_iChannel": re.compile(r"\biChannel\w*"),
    "uses_iMouse": re.compile(r"\biMouse\b"),
    "uses_texture": re.compile(r"\b(texture|texelFetch|textureLod|texture2D|textureGrad)\s*\("),
    "uses_iDate_or_audio": re.compile(r"\b(iDate|iSampleRate|iChannelTime)\b"),
}
_COMMENT = re.compile(r"//[^\n]*|/\*.*?\*/", re.DOTALL)
# Shadertoy built-ins the wrapper declares. LLM shaders often redeclare them, which is a
# compile error ("redefinition") unrelated to shader logic, so they are removed first.
_BUILTIN_UNIFORM = re.compile(
    r"\buniform\s+(?:(?:lowp|mediump|highp)\s+)?\w+\s+(?:iTime|iResolution|iFrame)\s*;")


# Stand-alone-style global fragment outputs (`out vec4 fragColor;` at line start). With the
# wrapper's own output this makes two outputs, which ESSL rejects without explicit locations
# while desktop GL accepts: a harness artifact, not shader behaviour. mainImage's `out`
# parameter is never matched because it is not a line-leading declaration ending in ';'.
_GLOBAL_OUT = re.compile(
    r"(?m)^[ \t]*(?:layout[ \t]*\([^)\n]*\)[ \t]*)?out[ \t]+(?:(?:lowp|mediump|highp)[ \t]+)?"
    r"vec4[ \t]+\w+[ \t]*;")


def _blank(m: re.Match) -> str:
    return re.sub(r"[^\n]", " ", m.group())


def strip_builtin_uniforms(code: str) -> str:
    """Blank out iTime/iResolution/iFrame redeclarations and stray global vec4 outputs
    (blanking keeps line numbers)."""
    return _GLOBAL_OUT.sub(_blank, _BUILTIN_UNIFORM.sub(_blank, code))


def prefilter(code: str) -> str | None:
    """Return rejection reason or None if shader is in scope."""
    stripped = _COMMENT.sub("", code)
    for reason, pat in REJECT_PATTERNS.items():
        if pat.search(stripped):
            return reason
    if not re.search(r"\bvoid\s+mainImage\s*\(", stripped):
        return "no_mainImage"
    return None


# Wrapper versions. v1 is frozen at prereg-v1 and must stay byte-identical. v2 (prereg-v2)
# adds Shadertoy's predefined HW_PERFORMANCE macro, which shaders test with `#if`.
_VERSION_EXTRA = {"v1": "", "v2": "#define HW_PERFORMANCE 1\n"}


def wrap(code: str, backend: str, version: str = "v1") -> str:
    """backend: 'gl' (native/mesa) or 'essl' (chromium); version: 'v1' or 'v2'."""
    if backend == "gl":
        header = GL_HEADER
    elif backend == "essl":
        header = ESSL_HEADER
    else:
        raise ValueError(f"unknown backend {backend!r}")
    if version not in _VERSION_EXTRA:
        raise ValueError(f"unknown wrapper version {version!r}")
    return (header + _VERSION_EXTRA[version] + _COMMON + strip_builtin_uniforms(code) + "\n"
            + _MAIN)
