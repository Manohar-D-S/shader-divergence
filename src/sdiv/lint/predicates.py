"""Syntactic 'provably safe' predicates over token lists (conservative whitelist)."""
from __future__ import annotations

from sdiv.lint.engine import Tok, match_paren, split_args, text_of

VEC_CTORS = {"vec2", "vec3", "vec4", "float", "mat2", "mat3", "mat4"}
NONNEG_FUNCS = {"abs", "exp", "exp2", "sqrt", "length", "fract", "smoothstep", "step",
                "distance", "inversesqrt", "sin01"}
NONNEG_IDS = {"iTime", "iResolution", "fragCoord", "gl_FragCoord", "iFrame"}
POS_FUNCS = {"exp", "exp2"}
POS_IDS = {"iResolution"}
Consts = dict[str, float]


def num_value(t: Tok) -> float | None:
    if t.kind != "num":
        return None
    try:
        s = t.text.rstrip("uUfF") if not t.text.lower().startswith("0x") else t.text.rstrip("uU")
        return float(int(s, 16)) if s.lower().startswith("0x") else float(s)
    except ValueError:
        return None


def strip_outer(ts: list[Tok]) -> list[Tok]:
    while len(ts) >= 2 and ts[0].text == "(" and match_paren(ts, 0) == len(ts) - 1:
        ts = ts[1:-1]
    return ts


def _split_top(ts: list[Tok], ops: set[str]) -> tuple[list[list[Tok]], list[str]]:
    parts: list[list[Tok]] = [[]]
    seen: list[str] = []
    depth = 0
    for i, t in enumerate(ts):
        if t.text in "([":
            depth += 1
        elif t.text in ")]":
            depth -= 1
        binary = i > 0 and (ts[i - 1].kind in ("id", "num") or ts[i - 1].text in ")]")
        if depth == 0 and t.text in ops and binary:
            parts.append([])
            seen.append(t.text)
        else:
            parts[-1].append(t)
    return parts, seen


def _single_call(ts: list[Tok]) -> tuple[str, list[list[Tok]]] | None:
    if len(ts) >= 3 and ts[0].kind == "id" and ts[1].text == "(" and match_paren(ts, 1) == len(ts) - 1:
        return ts[0].text, split_args(ts[2:-1])
    return None


def _id_chain_root(ts: list[Tok]) -> str | None:
    if not ts or ts[0].kind != "id":
        return None
    i = 1
    while i + 1 < len(ts) and ts[i].text == "." and ts[i + 1].kind == "id":
        i += 2
    return ts[0].text if i == len(ts) else None


def nonneg(ts: list[Tok], consts: Consts) -> bool:
    ts = strip_outer(ts)
    if not ts:
        return False
    terms, tops = _split_top(ts, {"+", "-"})
    if len(terms) > 1:
        return "-" not in tops and all(nonneg(t, consts) for t in terms)
    factors, _ = _split_top(ts, {"*", "/"})
    if len(factors) > 1:
        if len(factors) == 2 and text_of(factors[0]) == text_of(factors[1]):
            return True
        return all(nonneg(f, consts) for f in factors)
    if len(ts) == 1:
        v = num_value(ts[0])
        if v is not None:
            return v >= 0
        if ts[0].text in consts:
            return consts[ts[0].text] >= 0
    root = _id_chain_root(ts)
    if root is not None:
        return root in NONNEG_IDS
    call = _single_call(ts)
    if call is None:
        return False
    name, args = call
    if name in NONNEG_FUNCS:
        return True
    if name == "dot" and len(args) == 2:
        return text_of(args[0]) == text_of(args[1])
    if name == "max":
        return any(nonneg(a, consts) for a in args)
    if name == "min":
        return all(nonneg(a, consts) for a in args)
    if name == "clamp" and len(args) == 3:
        return nonneg(args[1], consts)
    if name == "pow" and args:
        return nonneg(args[0], consts)
    if name in VEC_CTORS:
        return all(nonneg(a, consts) for a in args)
    return False


def positive(ts: list[Tok], consts: Consts) -> bool:
    ts = strip_outer(ts)
    if not ts:
        return False
    terms, tops = _split_top(ts, {"+", "-"})
    if len(terms) > 1:
        return ("-" not in tops and all(nonneg(t, consts) for t in terms)
                and any(positive(t, consts) for t in terms))
    factors, _ = _split_top(ts, {"*", "/"})
    if len(factors) > 1:
        return all(positive(f, consts) for f in factors)
    if len(ts) == 1:
        v = num_value(ts[0])
        if v is not None:
            return v > 0
        if ts[0].text in consts:
            return consts[ts[0].text] > 0
    root = _id_chain_root(ts)
    if root is not None:
        return root in POS_IDS
    call = _single_call(ts)
    if call is None:
        return False
    name, args = call
    if name in POS_FUNCS:
        return True
    if name == "max":
        return any(positive(a, consts) for a in args)
    if name in VEC_CTORS:
        return bool(args) and all(positive(a, consts) for a in args)
    return False


def nonzero(ts: list[Tok], consts: Consts) -> bool:
    ts = strip_outer(ts)
    if not ts:
        return False
    if positive(ts, consts):
        return True
    # Heuristic guard per plan: `x + eps` (a positive literal added) counts as guarded.
    terms, tops = _split_top(ts, {"+", "-"})
    if len(terms) > 1 and "-" not in tops and any(
            len(t) == 1 and (num_value(t[0]) or 0) > 0 for t in terms):
        return True
    if ts[0].text == "-":
        return nonzero(ts[1:], consts)
    factors, _ = _split_top(ts, {"*", "/"})
    if len(factors) > 1:
        return all(nonzero(f, consts) for f in factors)
    if len(ts) == 1:
        v = num_value(ts[0])
        if v is not None:
            return v != 0
        if ts[0].text in consts:
            return consts[ts[0].text] != 0
    call = _single_call(ts)
    if call and call[0] in VEC_CTORS:  # vector nonzero if any component is provably nonzero
        return any(nonzero(a, consts) for a in call[1])
    return False


def in_unit_range(ts: list[Tok], consts: Consts) -> bool:
    """Provably within [-1, 1] (for acos/asin)."""
    ts = strip_outer(ts)
    v = _lit(ts)  # literal or negated literal, e.g. acos(-1.)
    if v is not None:
        return -1 <= v <= 1
    call = _single_call(ts)
    if call is None:
        return False
    name, args = call
    if name in {"sin", "cos"}:
        return True
    if name == "clamp" and len(args) == 3:
        lo = _lit(args[1])
        hi = _lit(args[2])
        return lo is not None and hi is not None and -1 <= lo and hi <= 1
    if name in {"min", "max"} and len(args) == 2:
        # min(max(x,-1),1) / max(min(x,1),-1): outer literal bound + inner opposite bound
        inner_name, ok = ("max", lambda v: v <= 1) if name == "min" else ("min", lambda v: v >= -1)
        want_lo = name == "max"
        for lit_arg, other in (args, args[::-1]):
            v = _lit(lit_arg)
            c = _single_call(strip_outer(other))
            if v is None or not ok(v) or c is None or c[0] != inner_name:
                continue
            bounds = [_lit(a) for a in c[1]]
            if any(b is not None and ((b <= 1) if want_lo else (b >= -1)) for b in bounds):
                return True
    return False


def _lit(ts: list[Tok]) -> float | None:
    ts = strip_outer(ts)
    if len(ts) == 1:
        return num_value(ts[0])
    if len(ts) == 2 and ts[0].text == "-":
        v = num_value(ts[1])
        return -v if v is not None else None
    return None


def const_value(ts: list[Tok], consts: Consts) -> float | None:
    """Numeric value of a literal, a negated literal, or a known constant name; else None."""
    v = _lit(ts)
    if v is not None:
        return v
    ts = strip_outer(ts)
    if len(ts) == 1 and ts[0].kind == "id":
        return consts.get(ts[0].text)
    return None
