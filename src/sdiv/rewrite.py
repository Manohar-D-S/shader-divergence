"""H1 scripted rewrites of sin-hash idioms (frozen at prereg-v2; no LLM involved).

(b) range_reduce: inside every idiom span, `sin(X)`/`cos(X)` -> `sin(mod(X, 2*pi))`.
(c) sine_free:   every idiom is replaced by a PCG integer hash of the same argument:
    P1 `fract(... sin(X) ...)` -> `_sdiv_hash(X)` in [0, 1);
    P2 `sin(X)`                -> `(2.0 * _sdiv_hash(X) - 1.0)` in [-1, 1].
    For P1, X is the argument of the first sin/cos inside the fract. Other terms in the
    fract argument are dropped (the hash replaces the whole idiom). This is intended, and
    spot-checked by hand per PREREG v2.
The hash uses floatBitsToUint and uint arithmetic only, both exactly specified in GLSL 3.30
and ESSL 3.00. That makes it bit-identical across renderers whenever X is.
"""
from __future__ import annotations

import re

from sdiv.idiom import _close, find_idioms

TWO_PI = "6.28318530718"
_TRIG = re.compile(r"\b(sin|cos)\s*\(")

HELPERS = """uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
"""

# Only used by sine_free_whole (arm d, post-hoc): never added to HELPERS itself, which arm
# (c)'s sine_free uses and which stays byte-identical to what was frozen at prereg-v2.
ROT_HELPER = """vec2 _sdiv_rot2(float x) {
    vec2 uv = vec2(2.0 * _sdiv_hash(x) - 1.0, 2.0 * _sdiv_hash(x + 1.0) - 1.0);
    return uv / max(length(uv), 1e-6);
}
vec2 _sdiv_rot2(vec2 x) { return _sdiv_rot2(x.x + 1000.0 * x.y); }
vec2 _sdiv_rot2(vec3 x) { return _sdiv_rot2(x.x + 1000.0 * x.y + 1000000.0 * x.z); }
vec2 _sdiv_rot2(vec4 x) { return _sdiv_rot2(x.x + 1000.0 * x.y + 1000000.0 * x.z + 1e9 * x.w); }
"""


def _trig_calls(text: str) -> list[tuple[int, int, int, int]]:
    """(call_start, arg_start, arg_end, call_end) for each sin/cos call in text."""
    out = []
    for m in _TRIG.finditer(text):
        end = _close(text, m.end() - 1)
        if end is not None:
            out.append((m.start(), m.end(), end - 1, end))
    return out


def _trig_calls_kind(text: str) -> list[tuple[str, int, int, int, int]]:
    """Like _trig_calls but keeps which function ("sin" or "cos") each call is."""
    out = []
    for m in _TRIG.finditer(text):
        end = _close(text, m.end() - 1)
        if end is not None:
            out.append((m.group(1), m.start(), m.end(), end - 1, end))
    return out


def _apply(src: str, edits: list[tuple[int, int, str]]) -> str:
    """Replace [start, end) ranges with text, applied right to left (non-overlapping)."""
    for s, e, text in sorted(edits, reverse=True):
        src = src[:s] + text + src[e:]
    return src


def range_reduce(src: str) -> str:
    edits = []
    for s, e, _kind in find_idioms(src):
        span = src[s:e]
        args: list[tuple[int, int]] = []
        for _cs, a0, a1, _ce in _trig_calls(span):
            if not any(p0 <= a0 and a1 <= p1 for p0, p1 in args):  # outermost calls only
                args.append((a0, a1))
        span_new = _apply(span, [(a0, a1, f"mod({span[a0:a1]}, {TWO_PI})") for a0, a1 in args])
        edits.append((s, e, span_new))
    return _apply(src, edits)


def sine_free(src: str) -> str:
    spans = find_idioms(src)
    if not spans:
        return src
    edits = []
    for s, e, kind in spans:
        span = src[s:e]
        calls = _trig_calls(span)
        if not calls:
            continue
        _cs, a0, a1, _ce = calls[0]
        arg = span[a0:a1]
        new = f"_sdiv_hash({arg})" if kind == "P1" else f"(2.0 * _sdiv_hash({arg}) - 1.0)"
        edits.append((s, e, new))
    return HELPERS + _apply(src, edits)


def quantized_hash(src: str) -> str:
    """Group-2 item (2026-12-15 review): the fairer "robust hash" baseline against (c). (c)
    hashes `floatBitsToUint(X)` directly, so if X itself differs by as little as 1 ULP across
    renderers (which sin_error_benchmark.py shows it typically does, even for X with no
    sin/cos in it at all - two renderers rarely agree on a dot-product's last bit either),
    the bit pattern differs and the avalanche hash maximally amplifies that, same mechanism
    as the original idiom (confirmed by H1's dataflow-contamination finding). Hashing
    `floor(X)` instead absorbs any sub-1.0 disagreement: two renderers that agree on X to
    better than +-1.0 (near-universal for this corpus's argument magnitudes; see
    sin_error_benchmark.py, worst observed disagreement ~2e-4) floor to the identical
    integer and therefore hash to the identical bit-exact value. The trade-off is coarser
    output (a lattice of constant cells instead of continuous noise, sacrificing fidelity to
    the original look) rather than reduced divergence risk itself.
    """
    spans = find_idioms(src)
    if not spans:
        return src
    edits = []
    for s, e, kind in spans:
        span = src[s:e]
        calls = _trig_calls(span)
        if not calls:
            continue
        _cs, a0, a1, _ce = calls[0]
        arg = span[a0:a1]
        new = f"_sdiv_hash(floor({arg}))" if kind == "P1" else f"(2.0 * _sdiv_hash(floor({arg})) - 1.0)"
        edits.append((s, e, new))
    return HELPERS + _apply(src, edits)


def quantized_hash_k(src: str, k: float) -> str:
    """Generalizes quantized_hash to a grid spacing of 1/k (quantized_hash is k=1.0): hashes
    `floor(X * k) / k`. Lets the divergence-vs-fidelity trade-off be swept as a curve instead
    of reported at one point (2026-12-15 review, item 3): larger k -> finer grid -> closer to
    the continuous (c) baseline (more fidelity, more divergence risk); smaller k -> coarser
    grid -> more renderer-robust, less fidelity. k must be > 0.
    """
    if k <= 0:
        raise ValueError(f"k must be > 0, got {k}")
    spans = find_idioms(src)
    if not spans:
        return src
    edits = []
    for s, e, kind in spans:
        span = src[s:e]
        calls = _trig_calls(span)
        if not calls:
            continue
        _cs, a0, a1, _ce = calls[0]
        arg = span[a0:a1]
        q = f"(floor(({arg}) * {k}) / {k})"
        new = f"_sdiv_hash({q})" if kind == "P1" else f"(2.0 * _sdiv_hash({q}) - 1.0)"
        edits.append((s, e, new))
    return HELPERS + _apply(src, edits)


def sine_free_whole(src: str) -> str:
    """H1 arm (d) (post-hoc, added after (c) failed to confirm H1): every `sin(X)`/`cos(X)`
    call in the WHOLE shader becomes `(2.0 * _sdiv_hash(X) - 1.0)` in [-1, 1], including calls
    outside any detected idiom span (e.g. a domain-warp `sin` that feeds into an idiom's
    argument, or an unrelated oscillator). Idiom spans are still replaced first via the same
    P1/P2 rule as sine_free, so a matched sin-hash keeps its [0, 1) range; every remaining
    bare call then gets the same treatment as sine_free's own P2 case.

    Tests whether (c)'s residual divergence is dataflow contamination from trig calls the
    idiom detector does not and should not match (plain oscillators, lighting, domain warp):
    if (d) collapses divergence further than (c), contamination is a real contributor; if not,
    the residual is confounding (divergence driven by code unrelated to any trig call at all,
    e.g. raymarching/lighting precision), consistent with the (c) hand-check.

    A `cos(X)` and `sin(X)` call sharing the exact same argument X (textually) are treated as
    a coupled pair rather than hashed independently: a 2026-12 hand-check found 3/56 shaders
    used a `#define ROT(a) mat2(cos(a), sin(a), -sin(a), cos(a))` rotation-matrix macro, where
    independent hashing gives cos(a)==sin(a)==k (same pure function, same input, called 4
    times), producing mat2(k, k, -k, k): not orthogonal (det = 2k^2, not 1), which is no
    longer a rotation and made the raymarching loops that used it diverge (NaN/timeout). A
    coupled pair instead gets one shared, normalized (c, s) with c^2+s^2 == 1 via _sdiv_rot2,
    which keeps ROT(a) an actual rotation.

    The "same argument text" check is approximate: it also fires when a cos(X) and sin(X)
    with the literal same X happen in two unrelated functions, not a shared mat2 (found while
    fixing this: PATHA*z reused by two separate path helpers, PATHA a vec2 constant, nothing
    to do with a rotation). _sdiv_rot2 is overloaded for vec2/vec3/vec4 too so this still
    compiles and stays bit-exact given the same X; it is just not always semantically a
    "rotation" when the coincidence is not one. Scripted, text-level rewriting cannot
    distinguish the two cases; this is conservative (never worse than independent hashing in
    the genuine rotation case) rather than exact.
    """
    had_idiom = bool(find_idioms(src))
    if had_idiom:
        src = sine_free(src)[len(HELPERS):]  # strip; re-added once, in the right order, below
    changed = had_idiom
    used_rot = False

    # Decide, once, from the full initial set of remaining bare calls, which argument texts
    # are coupled (both a sin(X) and a cos(X) with that exact X appear). Recomputing this
    # after each edit is wrong: once every sin(a) is replaced, a lone remaining cos(a) would
    # look uncoupled even though it was part of the same pair, undoing the fix below.
    by_arg: dict[str, set[str]] = {}
    for kind, _cs, a0, a1, _ce in _trig_calls_kind(src):
        by_arg.setdefault(src[a0:a1], set()).add(kind)
    coupled = {arg for arg, kinds in by_arg.items() if kinds == {"sin", "cos"}}

    while True:
        calls = _trig_calls_kind(src)
        if not calls:
            break
        kind, cs, a0, a1, ce = calls[0]  # leftmost; re-scan after each edit since offsets shift
        arg = src[a0:a1]
        if arg in coupled:
            new = f"_sdiv_rot2({arg}).y" if kind == "sin" else f"_sdiv_rot2({arg}).x"
            used_rot = True
        else:
            new = f"(2.0 * _sdiv_hash({arg}) - 1.0)"
        src = src[:cs] + new + src[ce:]
        changed = True
    if changed:
        src = _drop_const_if_calls_helper(src)
    # Build the prefix once, in the right order: _sdiv_rot2 (ROT_HELPER) calls _sdiv_hash
    # (HELPERS), and GLSL has no forward declarations, so HELPERS must come first. src never
    # carries its own copy past this point (stripped above when it came from sine_free), so
    # there is exactly one place either helper block is added.
    prefix = (HELPERS if changed else "") + (ROT_HELPER if used_rot else "")
    return prefix + src


_DEFINE_LINE = re.compile(r"^[ \t]*#define\s+(\w+)\s*\(", re.MULTILINE)


def _tainted_macros(src: str) -> set[str]:
    """Names of function-like macros whose #define line now calls _sdiv_hash/_sdiv_rot2
    (e.g. `#define ROT(a) mat2(_sdiv_rot2(a).x, ...)`). A *use* of such a macro, e.g.
    `ROT(1.0)`, never literally contains "_sdiv_hash(" - the macro only expands to that at
    GLSL preprocessing time, invisible to this text-level rewrite - so callers need these
    names to also recognize a tainted initializer through a macro, not just a direct call.
    """
    names = set()
    for m in _DEFINE_LINE.finditer(src):
        eol = src.find("\n", m.end())
        line = src[m.start():eol if eol != -1 else len(src)]
        if "_sdiv_hash(" in line or "_sdiv_rot2(" in line:
            names.add(m.group(1))
    return names


_CONST_LOOKAHEAD = r"\bconst\s+(?=([\w\[\]]+)\s+(\w+)\s*=)"


def _drop_const_if_calls_helper(src: str) -> str:
    """`const mat2 m = ROT(1.0);` with an original constant-foldable angle compiles, since
    GLSL constant-folds cos/sin of a literal. `_sdiv_hash`/`_sdiv_rot2` are real function
    calls, never a GLSL constant expression, so the same declaration with either substituted
    in - directly, through a tainted macro, or through another variable whose own `const`
    was dropped for the same reason (found while fixing the rotation-pair bug above: one
    shader has `const mat2 pp = 2.03*rotSome;` where `rotSome` itself needed de-consting) -
    no longer compiles as const. Drop `const` from any declaration whose initializer (up to
    the next top-level `;`) calls either helper, a tainted macro, or a variable this same
    pass already de-consted; repeat to a fixpoint since that unlocks further dependents.
    """
    tainted_macros = _tainted_macros(src)
    tainted_vars: set[str] = set()
    while True:
        names = tainted_macros | tainted_vars
        tainted_ref = re.compile(r"\b(?:" + "|".join(re.escape(n) for n in names) + r")\b") if names else None
        newly_tainted: set[str] = []

        # Lookahead requires "<type> <name> =" right after "const ", so this only matches a
        # variable declaration with an inline initializer, never a parameter qualifier like
        # "const in vec3 x" (GLSL has no default parameter values, so those are never
        # followed by "="). Without that, scanning to the next ";" from a parameter's
        # "const" could run past the whole function body and strip it on unrelated code.
        def repl(m: re.Match, src: str = src, tainted_ref: re.Pattern | None = tainted_ref,
                 newly_tainted: list[str] = newly_tainted) -> str:
            semi = src.find(";", m.end())
            stmt = src[m.end():semi] if semi != -1 else ""
            if ("_sdiv_hash(" in stmt or "_sdiv_rot2(" in stmt
                    or (tainted_ref and tainted_ref.search(stmt))):
                newly_tainted.append(m.group(2))
                return ""
            return m.group(0)

        new_src = re.sub(_CONST_LOOKAHEAD, repl, src)
        if new_src == src:
            return src
        src = new_src
        tainted_vars |= set(newly_tainted)
