"""One-off confirmatory check for the plasma case study (Sec. IV, Case studies): verifies that
`pow` of a negative base, not some other mechanism, drives the qwen2.5-coder plasma_09 divergence
(FLIP 0.83, Fig. panel) by re-rendering a single-line variant that takes abs() before pow().
Writes data/results/plasma_pow_check.json and numbers.json["plasma_pow_check"].
"""
from __future__ import annotations

import json

from sdiv import config
from sdiv.pipeline import outcomes, pair_table, render_corpus


def main() -> None:
    src = (config.GENERATED / "qwen2.5-coder_7b" / "plasma_09.glsl").read_text(encoding="utf-8")
    old = "color = pow(color, vec3(0.5)); // Apply gamma correction"
    new = "color = pow(abs(color), vec3(0.5)); // Apply gamma correction (abs: pow-negative-base check)"
    assert old in src
    modified = src.replace(old, new)

    items = [("plasmacheck_orig", "plasma_09", src), ("plasmacheck_absfix", "plasma_09", modified)]
    rows = render_corpus(items, config.BACKENDS, wrap_version="v2")
    pairs = pair_table(rows)
    out = outcomes(rows, pairs)

    result = {
        row["group"].replace("plasmacheck_", ""): {
            "diverged": bool(row["diverged"]), "max_flip": round(float(row["max_flip"]), 6),
        }
        for _, row in out.iterrows()
    }
    (config.RESULTS / "plasma_pow_check.json").write_text(json.dumps(result, indent=1), encoding="utf-8")
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["plasma_pow_check"] = result
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(result, indent=1))


if __name__ == "__main__":
    main()
