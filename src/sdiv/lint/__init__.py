from sdiv.lint.engine import Flag, run_rules, tokenize
from sdiv.lint.rules import ALL_RULES


def lint(src: str) -> list[Flag]:
    return run_rules(src, ALL_RULES)


__all__ = ["ALL_RULES", "Flag", "lint", "tokenize"]
