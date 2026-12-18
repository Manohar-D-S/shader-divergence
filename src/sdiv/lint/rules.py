"""UB01-UB12. Each rule: id, severity, message, check(toks) -> flags."""
from __future__ import annotations

import re

from sdiv.lint.engine import Flag, Tok, calls, match_paren, text_of
from sdiv.lint.predicates import (
    Consts,
    const_value,
    in_unit_range,
    nonneg,
    nonzero,
    num_value,
    positive,
)

TYPES = {"float", "int", "uint", "bool", "vec2", "vec3", "vec4", "ivec2", "ivec3", "ivec4",
         "uvec2", "uvec3", "uvec4", "bvec2", "bvec3", "bvec4", "mat2", "mat3", "mat4"}


def _snip(toks: list[Tok]) -> str:
    s = text_of(toks)
    return s if len(s) <= 80 else s[:77] + "..."


def collect_consts(toks: list[Tok]) -> Consts:
    """`const T NAME = literal;` and `#define NAME literal` (positive/negative numeric literals)."""
    out: Consts = {}
    for i, t in enumerate(toks):
        if t.text == "const" and i + 4 < len(toks) and toks[i + 2].kind == "id" and toks[i + 3].text == "=":
            j = i + 4
            sign = -1.0 if toks[j].text == "-" else 1.0
            j += toks[j].text == "-"
            v = num_value(toks[j]) if j < len(toks) else None
            if v is not None and j + 1 < len(toks) and toks[j + 1].text in (";", ","):
                out[toks[i + 2].text] = sign * v
        if t.text == "define" and i + 2 < len(toks) and toks[i + 1].kind == "id":
            v = num_value(toks[i + 2])
            if v is not None and toks[i + 2].line == t.line:
                out[toks[i + 1].text] = v
    return out


class _Base:
    id = ""
    severity = "warning"
    message = ""

    def flag(self, tok: Tok, snippet: str) -> Flag:
        return Flag(self.id, tok.line, snippet)


class _CallRule(_Base):
    """Flag calls to `funcs` where `unsafe(args, consts)` holds."""
    funcs: tuple[str, ...] = ()

    def unsafe(self, name: str, args: list[list[Tok]], consts: Consts) -> bool:
        raise NotImplementedError

    def check(self, toks: list[Tok]) -> list[Flag]:
        consts = collect_consts(toks)
        out = []
        for f in self.funcs:
            for i, args in calls(toks, f):
                if self.unsafe(f, args, consts):
                    j = match_paren(toks, i + 1)
                    out.append(self.flag(toks[i], _snip(toks[i:j + 1])))
        return out


class UB01PowNegBase(_CallRule):
    id, severity = "UB01_POW_NEG_BASE", "error"
    message = "pow(x, y) is undefined for x < 0 (and x == 0 with y <= 0)"
    funcs = ("pow",)

    def unsafe(self, name, args, consts):
        return len(args) >= 1 and not nonneg(args[0], consts)


class UB02NormalizeZero(_CallRule):
    id, severity = "UB02_NORMALIZE_ZERO", "error"
    message = "normalize(v) of a zero-length vector is undefined"
    funcs = ("normalize",)

    def unsafe(self, name, args, consts):
        return len(args) >= 1 and not nonzero(args[0], consts)


class UB04DomainSqrtLog(_CallRule):
    id, severity = "UB04_DOMAIN_SQRT_LOG", "error"
    message = "sqrt/log/log2/inversesqrt argument not provably in domain"
    funcs = ("sqrt", "log", "log2", "inversesqrt")

    def unsafe(self, name, args, consts):
        if not args:
            return False
        return not (nonneg(args[0], consts) if name == "sqrt" else positive(args[0], consts))


class UB05DomainAcosAsin(_CallRule):
    id, severity = "UB05_DOMAIN_ACOS_ASIN", "error"
    message = "acos/asin argument not provably within [-1, 1]"
    funcs = ("acos", "asin")

    def unsafe(self, name, args, consts):
        return bool(args) and not in_unit_range(args[0], consts)


class UB06AtanZero(_CallRule):
    id, severity = "UB06_ATAN_ZERO", "warning"
    message = "atan(y, x) is undefined when both are zero"
    funcs = ("atan",)

    def unsafe(self, name, args, consts):
        return len(args) == 2 and not any(nonzero(a, consts) for a in args)


class UB08ModNeg(_Base):
    id, severity = "UB08_MOD_NEG", "warning"
    message = "integer % with a possibly negative operand is undefined (float mod() is defined)"

    def check(self, toks: list[Tok]) -> list[Flag]:
        out = []
        for i, t in enumerate(toks):
            if t.text == "%" and i > 0 and not (
                    toks[i - 1].kind == "num" and (num_value(toks[i - 1]) or 0) >= 0):
                out.append(self.flag(t, _snip(toks[max(0, i - 2):i + 3])))
        return out


def _denominator(toks: list[Tok], i: int) -> list[Tok]:
    """Tokens of the operand right after the '/' at index i."""
    j = i + 1
    if j < len(toks) and toks[j].text in "+-":
        j += 1
    if j < len(toks) and toks[j].text == "(":
        j = match_paren(toks, j) + 1
    elif j < len(toks):
        j += 1
        if j < len(toks) and toks[j].text == "(" and toks[j - 1].kind == "id":
            j = match_paren(toks, j) + 1
    while j < len(toks) and toks[j].text in (".", "[") and j + 1 < len(toks):
        if toks[j].text == ".":
            j += 2
        else:
            depth = 0
            while j < len(toks):
                depth += toks[j].text == "["
                depth -= toks[j].text == "]"
                j += 1
                if depth == 0:
                    break
    return toks[i + 1:j]


class UB03DivByVar(_Base):
    id, severity = "UB03_DIV_BY_VAR", "warning"
    message = "division by a non-constant expression without a guard"

    def check(self, toks: list[Tok]) -> list[Flag]:
        consts = collect_consts(toks)
        out = []
        for i, t in enumerate(toks):
            if t.text in ("/", "/=") and i > 0:
                den = _denominator(toks, i)
                if den and not nonzero(den, consts):
                    out.append(self.flag(t, _snip(toks[max(0, i - 2):i + 1 + len(den)])))
        return out


class UB07UninitLocal(_Base):
    id, severity = "UB07_UNINIT_LOCAL", "error"
    message = "local variable read before assignment on some path"

    def check(self, toks: list[Tok]) -> list[Flag]:
        out = []
        depth = 0
        depths = []
        for t in toks:
            depth += t.text == "{"
            depths.append(depth)
            depth -= t.text == "}"
        for i, t in enumerate(toks):
            if t.text not in TYPES or depths[i] == 0:
                continue
            # `type a, b;` with no initialiser
            j = i + 1
            names = []
            while j < len(toks) and toks[j].kind == "id":
                names.append(toks[j])
                j += 1
                if j < len(toks) and toks[j].text == ",":
                    j += 1
                else:
                    break
            if not names or j >= len(toks) or toks[j].text != ";":
                continue
            if i > 0 and toks[i - 1].text in ("out", "inout", "in", "(", ","):
                continue
            for n in names:
                fl = self._first_use(toks, j + 1, n.text, depths[i])
                if fl is not None:
                    out.append(self.flag(toks[fl], _snip(toks[max(0, fl - 1):fl + 3])))
        return out

    @staticmethod
    def _first_use(toks: list[Tok], start: int, name: str, decl_depth: int) -> int | None:
        depth = decl_depth
        for k in range(start, len(toks)):
            tk = toks[k]
            depth += tk.text == "{"
            depth -= tk.text == "}"
            if depth < decl_depth:
                return None  # left the declaring scope
            if tk.kind == "id" and tk.text == name and not (k > 0 and toks[k - 1].text == "."):
                m = k + 1
                while m + 1 < len(toks) and toks[m].text == "." and toks[m + 1].kind == "id":
                    m += 2
                is_write = m < len(toks) and toks[m].text == "="
                if (k > 0 and toks[k - 1].text in ("(", ",") and m < len(toks)
                        and toks[m].text in (",", ")") and _in_user_call(toks, k)):
                    is_write = True  # possibly an `out` argument: cannot prove a read
                return None if is_write else k
        return None


def _in_user_call(toks: list[Tok], k: int) -> bool:
    """True if token k is a direct argument of a call to a non-constructor function."""
    depth = 0
    for j in range(k - 1, -1, -1):
        depth += toks[j].text == ")"
        depth -= toks[j].text == "("
        if depth < 0:
            return j > 0 and toks[j - 1].kind == "id" and toks[j - 1].text not in TYPES
    return False


class UB09ArrayOOB(_Base):
    id, severity = "UB09_ARRAY_OOB", "warning"
    message = "dynamic array index not clamped or bounded by a constant loop"

    def check(self, toks: list[Tok]) -> list[Flag]:
        consts = collect_consts(toks)
        arrays: dict[str, float] = {}
        for i, t in enumerate(toks):
            if t.text in TYPES and i + 4 < len(toks) and toks[i + 1].kind == "id" \
                    and toks[i + 2].text == "[" and toks[i + 3].kind == "num":
                arrays[toks[i + 1].text] = num_value(toks[i + 3]) or 0
        if not arrays:
            return []
        loop_vars = self._bounded_loop_vars(toks, consts)
        out = []
        for i, t in enumerate(toks[:-2]):
            if t.kind == "id" and t.text in arrays and toks[i + 1].text == "[":
                depth, j = 0, i + 1
                while j < len(toks):
                    depth += toks[j].text == "["
                    depth -= toks[j].text == "]"
                    if depth == 0:
                        break
                    j += 1
                idx = toks[i + 2:j]
                if self._safe_index(idx, loop_vars, consts, arrays[t.text]):
                    continue
                if i > 0 and toks[i - 1].text in TYPES:
                    continue  # declaration
                out.append(self.flag(t, _snip(toks[i:j + 1])))
        return out

    @staticmethod
    def _safe_index(idx: list[Tok], loop_vars: dict[str, float], consts: Consts, size: float) -> bool:
        if len(idx) == 1:
            if idx[0].kind == "num" or idx[0].text in consts:
                return True
            if idx[0].text in loop_vars:
                return loop_vars[idx[0].text] <= size
        return any(t.text in ("clamp", "min", "%", "mod") for t in idx)

    @staticmethod
    def _bounded_loop_vars(toks: list[Tok], consts: Consts) -> dict[str, float]:
        """loop var -> exclusive upper bound, for `i < CONST` / `i <= CONST` loops."""
        out: dict[str, float] = {}
        for i, t in enumerate(toks):
            if t.text == "for" and i + 1 < len(toks) and toks[i + 1].text == "(":
                j = match_paren(toks, i + 1)
                parts = _for_parts(toks[i + 2:j])
                if len(parts) == 3 and len(parts[1]) == 3 and parts[1][1].text in ("<", "<="):
                    bound = parts[1][2]
                    val = num_value(bound) if bound.kind == "num" else consts.get(bound.text)
                    if val is not None:
                        out[parts[1][0].text] = val + (parts[1][1].text == "<=")
        return out


def _for_parts(ts: list[Tok]) -> list[list[Tok]]:
    parts: list[list[Tok]] = [[]]
    for t in ts:
        if t.text == ";":
            parts.append([])
        else:
            parts[-1].append(t)
    return parts


class UB10IntOverflowHash(_Base):
    id, severity = "UB10_INT_OVERFLOW_HASH", "warning"
    message = "integer multiplication by a large constant may overflow / large float->int conversion"
    BIG = 10_000

    def check(self, toks: list[Tok]) -> list[Flag]:
        out = []
        for i, t in enumerate(toks):
            if t.text == "*":
                for n in (toks[i - 1] if i > 0 else None, toks[i + 1] if i + 1 < len(toks) else None):
                    if n is not None and n.kind == "num" and self._is_int_lit(n) and (num_value(n) or 0) >= self.BIG:
                        out.append(self.flag(t, _snip(toks[max(0, i - 2):i + 3])))
                        break
        for name in ("int", "uint"):
            for i, args in calls(toks, name):
                j = match_paren(toks, i + 1)
                body = toks[i + 2:j]
                if any(b.kind == "num" and (num_value(b) or 0) >= self.BIG for b in body):
                    out.append(self.flag(toks[i], _snip(toks[i:j + 1])))
        return out

    @staticmethod
    def _is_int_lit(t: Tok) -> bool:
        if t.text[-1] in "uU":  # unsigned arithmetic wraps modulo 2^32: defined
            return False
        return not re.search(r"[.eE]", t.text) or t.text.lower().startswith("0x")


class UB11NonconstLoop(_Base):
    id, severity = "UB11_NONCONST_LOOP", "info"
    message = "loop bound depends on a non-constant (compiler-dependent unrolling)"

    def check(self, toks: list[Tok]) -> list[Flag]:
        consts = collect_consts(toks)
        out = []
        for i, t in enumerate(toks[:-1]):
            if t.text == "for" and toks[i + 1].text == "(":
                j = match_paren(toks, i + 1)
                parts = _for_parts(toks[i + 2:j])
                if len(parts) == 3 and not self._const_cond(parts[1], consts):
                    out.append(self.flag(t, _snip(toks[i:j + 1])))
            elif t.text == "while" and toks[i + 1].text == "(":
                j = match_paren(toks, i + 1)
                cond = toks[i + 2:j]
                # while(true)-style or all-constant conditions only are "constant"
                if any(c.kind == "id" and c.text not in consts for c in cond):
                    out.append(self.flag(t, _snip(toks[i:j + 1])))
        return out

    @staticmethod
    def _const_cond(cond: list[Tok], consts: Consts) -> bool:
        ops = [k for k, t in enumerate(cond) if t.text in ("<", "<=", ">", ">=", "!=")]
        if len(ops) != 1:
            return False
        rhs = cond[ops[0] + 1:]
        return len(rhs) == 1 and (rhs[0].kind == "num" or rhs[0].text in consts)


class UB12SmoothstepEdges(_CallRule):
    id, severity = "UB12_SMOOTHSTEP_EDGES", "error"
    message = "smoothstep(e0, e1, x) is undefined when e0 >= e1 (reversed or equal edges)"
    funcs = ("smoothstep",)

    def unsafe(self, name, args, consts):
        if len(args) != 3:
            return False
        e0, e1 = const_value(args[0], consts), const_value(args[1], consts)
        return e0 is not None and e1 is not None and e0 >= e1


ALL_RULES = [UB01PowNegBase(), UB02NormalizeZero(), UB03DivByVar(), UB04DomainSqrtLog(),
             UB05DomainAcosAsin(), UB06AtanZero(), UB07UninitLocal(), UB08ModNeg(),
             UB09ArrayOOB(), UB10IntOverflowHash(), UB11NonconstLoop(),
             UB12SmoothstepEdges()]
RULES_BY_ID = {r.id: r for r in ALL_RULES}
