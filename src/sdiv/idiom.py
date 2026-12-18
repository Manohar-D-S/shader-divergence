"""Sin-hash idiom detector (frozen at prereg-v2).

P1: `fract( ... )` whose argument contains a `sin(`/`cos(` call and a numeric literal >= 100
    (e.g. fract(sin(dot(p, k)) * 43758.5453), fract(1e4 * sin(x))).
P2: `sin( ... )`/`cos( ... )` whose own argument contains a literal >= 1000 and that is not
    already inside a P1 span (the audit's variant with no fract: sin(dot(g, k) * 43758.5)).
Works on comment-stripped text, so #define macros and helper-function bodies are covered.
Never raises: unbalanced input simply yields no match for that call.
"""
from __future__ import annotations

import re

from sdiv.lint.engine import strip_comments

P1_MIN = 100.0   # fract-wrapped: fract makes it a hash even with modest multipliers
P2_MIN = 1000.0  # bare sin/cos: only very large arguments (plain waves use < 1000)
_CALL = re.compile(r"\b(fract|sin|cos)\s*\(")
_NUM = re.compile(r"(?<![\w.])(\d+\.\d*|\.\d+|\d+)(?:[eE][+-]?\d+)?")


def _close(src: str, open_idx: int) -> int | None:
    """Index just past the ')' that closes the '(' at open_idx, or None if unbalanced."""
    depth = 0
    for k in range(open_idx, len(src)):
        depth += src[k] == "("
        depth -= src[k] == ")"
        if depth == 0:
            return k + 1
    return None


def _has_big_literal(text: str, threshold: float) -> bool:
    for m in _NUM.finditer(text):
        try:
            if float(m.group(0)) >= threshold:
                return True
        except ValueError:
            continue
    return False


def find_idioms(src: str) -> list[tuple[int, int, str]]:
    """(start, end, kind) spans in the comment-stripped source (same offsets as src)."""
    clean = strip_comments(src)
    calls = []
    for m in _CALL.finditer(clean):
        end = _close(clean, m.end() - 1)
        if end is not None:
            calls.append((m.group(1), m.start(), end, clean[m.end():end - 1]))
    spans: list[tuple[int, int, str]] = []
    for name, s, e, arg in calls:
        if name == "fract" and re.search(r"\b(sin|cos)\s*\(", arg) and _has_big_literal(arg, P1_MIN):
            spans.append((s, e, "P1"))
    for name, s, e, arg in calls:
        inside_p1 = any(ps <= s and e <= pe for ps, pe, _ in spans)
        if name in ("sin", "cos") and _has_big_literal(arg, P2_MIN) and not inside_p1:
            spans.append((s, e, "P2"))
    return sorted(spans)


def uses_sin_hash(src: str) -> bool:
    return bool(find_idioms(src))
