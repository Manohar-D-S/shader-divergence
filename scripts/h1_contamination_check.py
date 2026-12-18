"""Quantifies the "dataflow contamination" explanation for why the scoped fix (c) barely
reduces divergence: does the idiom-matched span's argument depend on a sin/cos/tan call
that sine_free() never touches (because it's outside the matched span)? If so, (c) still
inherits that upstream trig call's cross-renderer disagreement no matter how the idiom's
own hash is implemented. This was previously only eyeballed by hand on a few shaders
(noted in docs/DECISIONS.md and the 2026-12-15 chat record) with no reproducible number
behind it; this script gives one, from the same H1 population.

A shader counts as contaminated if it contains at least one sin/cos/tan call that lies
outside every matched idiom span (find_idioms). Writes numbers.json["h1_contamination"].
"""
from __future__ import annotations

import json
import re

import pandas as pd

from sdiv import config
from sdiv.analysis.divergence import _valid
from sdiv.idiom import find_idioms, uses_sin_hash
from sdiv.lint.engine import strip_comments

_TRIG_CALL = re.compile(r"\b(sin|cos|tan)\s*\(")


def population() -> list[tuple[str, str, str]]:
    o = pd.read_csv(config.RESULTS / "outcomes.csv")
    o = o[_valid(o)]
    pop = []
    for g, i in zip(o["group"], o["id"], strict=True):
        f = config.HUMAN / f"{i}.glsl" if g == "human" else config.GENERATED / g / f"{i}.glsl"
        src = f.read_text(encoding="utf-8")
        if uses_sin_hash(src):
            pop.append((g, i, src))
    return pop


def has_contaminating_trig(src: str) -> bool:
    clean = strip_comments(src)
    spans = find_idioms(clean)
    for m in _TRIG_CALL.finditer(clean):
        if not any(s <= m.start() < e for s, e, _ in spans):
            return True
    return False


def main() -> None:
    pop = population()
    flags = [has_contaminating_trig(src) for _, _, src in pop]
    llm_flags = [f for f, (g, _, _) in zip(flags, pop, strict=True) if g != "human"]
    human_flags = [f for f, (g, _, _) in zip(flags, pop, strict=True) if g == "human"]
    out = {
        "all": {"n": len(flags), "n_contaminated": sum(flags),
               "fraction": round(sum(flags) / len(flags), 6)},
        "llm": {"n": len(llm_flags), "n_contaminated": sum(llm_flags),
               "fraction": round(sum(llm_flags) / len(llm_flags), 6) if llm_flags else None},
        "human": {"n": len(human_flags), "n_contaminated": sum(human_flags),
                 "fraction": round(sum(human_flags) / len(human_flags), 6) if human_flags else None},
    }
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["h1_contamination"] = out
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
