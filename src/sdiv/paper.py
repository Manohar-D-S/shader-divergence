"""Paper build: every number comes from paper/numbers.json via {{dotted.key[:fmt]}} placeholders.
Formats: pct (percent, 1 decimal), p (p-value with its operator: '= 0.013', '= 1.2e-05',
'< 1e-15' on underflow), int, sci (scientific, 2 significant figures - for a value too
small for the 3-decimal default, e.g. a raw ULP-scale difference that would round to
'0.000'), default (floats to 3 decimals). A missing key raises KeyError, so the build fails."""
from __future__ import annotations

import re

PLACEHOLDER = re.compile(r"\{\{\s*([\w.\-|]+)(?::(\w+))?\s*\}\}")


def _lookup(numbers: dict, key: str):
    cur = numbers
    for part in key.split("."):
        if isinstance(cur, list) and part.isdigit() and int(part) < len(cur):
            cur = cur[int(part)]
        elif isinstance(cur, dict) and part in cur:
            cur = cur[part]
        else:
            raise KeyError(f"numbers.json has no key {key!r}")
    return cur


def _fmt(v, fmt: str | None) -> str:
    if fmt == "pct":
        return f"{100 * v:.1f}%"
    if fmt == "p":
        if v < 1e-15:  # float underflow: report a bound, never "0"
            return "< 1e-15"
        return f"= {v:.2g}" if v < 0.001 else f"= {v:.3f}"
    if fmt == "int":
        return str(int(v))
    if fmt == "sci":
        return f"{v:.2g}"
    if isinstance(v, float):
        return f"{v:.3f}"
    return str(v)


def render_template(text: str, numbers: dict) -> str:
    return PLACEHOLDER.sub(lambda m: _fmt(_lookup(numbers, m.group(1)), m.group(2)), text)
