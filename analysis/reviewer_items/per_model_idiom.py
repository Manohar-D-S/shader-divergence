"""Reviewer item 4: per-model (not pooled) idiom rates, for qwen2.5-coder_7b and
llama3.1_8b separately. For each model: (a) the number and rate of valid shaders using the
fract(sin(x)*K) idiom (`uses_sin_hash`), with a 95% Clopper-Pearson CI; (b) the divergence
rate with the idiom vs without it, for that model only, with a Fisher exact test. Post-hoc,
same footing as review_response.py and make_paper_assets.py. Writes
analysis/reviewer_items/per_model_idiom.csv.
"""
from __future__ import annotations

import csv
from pathlib import Path

import pandas as pd
from scipy.stats import beta, fisher_exact

from sdiv import config
from sdiv.analysis.divergence import _valid
from sdiv.idiom import uses_sin_hash

OUT = Path(__file__).parent / "per_model_idiom.csv"
MODELS = ["qwen2.5-coder_7b", "llama3.1_8b"]


def _src(group: str, shader_id: str) -> str:
    f = config.HUMAN / f"{shader_id}.glsl" if group == "human" else config.GENERATED / group / f"{shader_id}.glsl"
    return f.read_text(encoding="utf-8")


def clopper_pearson(k: int, n: int, alpha: float = 0.05) -> tuple[float, float]:
    lo = 0.0 if k == 0 else beta.ppf(alpha / 2, k, n - k + 1)
    hi = 1.0 if k == n else beta.ppf(1 - alpha / 2, k + 1, n - k)
    return float(lo), float(hi)


def per_model_idiom(out: pd.DataFrame) -> list[dict]:
    v = out[_valid(out)].copy()
    v["idiom"] = [uses_sin_hash(_src(g, i)) for g, i in zip(v["group"], v["id"], strict=True)]

    rows = []
    for model in MODELS:
        sub = v[v["group"] == model]
        n_valid = len(sub)
        n_idiom = int(sub["idiom"].sum())
        idiom_rate = n_idiom / n_valid if n_valid else None
        ci_lo, ci_hi = clopper_pearson(n_idiom, n_valid)

        idiom_sub = sub[sub["idiom"]]
        nonidiom_sub = sub[~sub["idiom"]]
        n_idiom_diverged = int(idiom_sub["diverged"].sum())
        n_nonidiom_diverged = int(nonidiom_sub["diverged"].sum())
        idiom_diverged_rate = n_idiom_diverged / len(idiom_sub) if len(idiom_sub) else None
        nonidiom_diverged_rate = n_nonidiom_diverged / len(nonidiom_sub) if len(nonidiom_sub) else None

        table = [[n_idiom_diverged, len(idiom_sub) - n_idiom_diverged],
                  [n_nonidiom_diverged, len(nonidiom_sub) - n_nonidiom_diverged]]
        _, fisher_p = fisher_exact(table)

        rows.append({
            "model": model,
            "n_valid": n_valid,
            "n_idiom": n_idiom,
            "idiom_rate": round(idiom_rate, 6) if idiom_rate is not None else None,
            "idiom_rate_ci_lo": round(ci_lo, 6),
            "idiom_rate_ci_hi": round(ci_hi, 6),
            "n_idiom_diverged": n_idiom_diverged,
            "idiom_diverged_rate": round(idiom_diverged_rate, 6) if idiom_diverged_rate is not None else None,
            "n_nonidiom_diverged_denom": len(nonidiom_sub),
            "nonidiom_diverged_rate": round(nonidiom_diverged_rate, 6) if nonidiom_diverged_rate is not None else None,
            "fisher_p": round(float(fisher_p), 6),
        })
    return rows


def main() -> None:
    out = pd.read_csv(config.RESULTS / "outcomes.csv")
    rows = per_model_idiom(out)
    with open(OUT, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)
    print(f"wrote {OUT} ({len(rows)} rows)")
    for r in rows:
        print(r)


if __name__ == "__main__":
    main()
