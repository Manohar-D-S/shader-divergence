"""Lightweight GLSL tokenizer + call/expression extraction. Never raises on any input.

Precision limits (documented for the paper): no type inference, no preprocessor expansion,
no inter-procedural analysis; "provably safe" is a syntactic whitelist.
"""
from __future__ import annotations

import re
from dataclasses import dataclass
from typing import Protocol

TOKEN_RE = re.compile(
    r"""(?P<ws>\s+)|(?P<num>(?:\d+\.\d*|\.\d+|\d+)(?:[eE][+-]?\d+)?[uUfF]?|0[xX][0-9a-fA-F]+[uU]?)"""
    r"""|(?P<id>[A-Za-z_]\w*)|(?P<op>\+\+|--|<<|>>|[<>=!+\-*/%]=|&&|\|\||[-+*/%<>=!&|^~?:;,.(){}\[\]])""",
)
_STRIP = re.compile(r'//[^\n]*|/\*.*?(?:\*/|\Z)|"(?:\\.|[^"\\])*"', re.DOTALL)


@dataclass(frozen=True)
class Tok:
    text: str
    kind: str  # num | id | op
    line: int


@dataclass(frozen=True)
class Flag:
    rule_id: str
    line: int
    snippet: str


def strip_comments(src: str) -> str:
    """Blank out comments/strings but keep newlines so line numbers survive."""
    return _STRIP.sub(lambda m: re.sub(r"[^\n]", " ", m.group()), src)


def tokenize(src: str) -> list[Tok]:
    clean = strip_comments(src)
    toks: list[Tok] = []
    line, pos = 1, 0
    while pos < len(clean):
        m = TOKEN_RE.match(clean, pos)
        if not m:  # unknown char (#, \, @, ...): skip it
            if clean[pos] == "\n":
                line += 1
            pos += 1
            continue
        kind = m.lastgroup or "ws"
        text = m.group()
        if kind != "ws":
            toks.append(Tok(text, kind, line))
        line += text.count("\n")
        pos = m.end()
    return toks


def match_paren(toks: list[Tok], i: int) -> int:
    """Index of matching ')' for '(' at i, or len(toks)-1 if unbalanced."""
    depth = 0
    for j in range(i, len(toks)):
        if toks[j].text == "(":
            depth += 1
        elif toks[j].text == ")":
            depth -= 1
            if depth == 0:
                return j
    return len(toks) - 1


def split_args(toks: list[Tok]) -> list[list[Tok]]:
    """Split tokens between call parens at top-level commas."""
    args: list[list[Tok]] = [[]]
    depth = 0
    for t in toks:
        if t.text in "([":
            depth += 1
        elif t.text in ")]":
            depth -= 1
        if t.text == "," and depth == 0:
            args.append([])
        else:
            args[-1].append(t)
    return [a for a in args if a]


def calls(toks: list[Tok], name: str) -> list[tuple[int, list[list[Tok]]]]:
    """All calls `name(...)`; returns (token index, args)."""
    out = []
    for i, t in enumerate(toks[:-1]):
        if t.kind == "id" and t.text == name and toks[i + 1].text == "(":
            if i > 0 and toks[i - 1].text == ".":
                continue
            j = match_paren(toks, i + 1)
            out.append((i, split_args(toks[i + 2:j])))
    return out


def text_of(toks: list[Tok]) -> str:
    return " ".join(t.text for t in toks)


class Rule(Protocol):
    id: str
    severity: str
    message: str

    def check(self, toks: list[Tok]) -> list[Flag]: ...


def run_rules(src: str, rules: list[Rule]) -> list[Flag]:
    """Run all rules; a crashing rule is swallowed so the linter never raises."""
    try:
        toks = tokenize(src)
    except Exception:  # noqa: BLE001  pragma: no cover - linter must never raise
        return []
    flags: list[Flag] = []
    for r in rules:
        try:
            flags.extend(r.check(toks))
        except Exception:  # noqa: BLE001, S112  pragma: no cover - linter must never raise
            continue
    return sorted(flags, key=lambda f: (f.line, f.rule_id, f.snippet))
