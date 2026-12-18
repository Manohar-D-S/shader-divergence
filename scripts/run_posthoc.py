"""POST-HOC, exploratory (not in PREREG): (1) does the fract(sin(...)) hash idiom predict
divergence? (2) heuristic root-cause table for diverged shaders. Writes numbers.json["posthoc"]."""
from __future__ import annotations

import json
import re

import pandas as pd

from sdiv import config
from sdiv.analysis import stats
from sdiv.analysis.divergence import _valid

HASH = re.compile(r"fract\s*\(\s*sin\s*\(")
ORDER = "first match: nan_inf, sin_hash_precision, primary_ub_flag, subtle_low_amplitude, unexplained"


def _src(g: str, i: str) -> str:
    f = config.HUMAN / f"{i}.glsl" if g == "human" else config.GENERATED / g / f"{i}.glsl"
    return f.read_text(encoding="utf-8")


def _cause(r) -> str:
    if r.nan_px > 0 or r.inf_px > 0:
        return "nan_inf"
    if r.sinhash:
        return "sin_hash_precision"
    if r.n_primary > 0:
        return "primary_ub_flag"
    if r.max_pixel_frac <= config.PIXEL_FRACTION_THRESHOLD:
        return "subtle_low_amplitude"  # diverged on FLIP only: <=1% pixels over 8/255
    return "unexplained"


def main() -> None:
    o = pd.read_csv(config.RESULTS / "outcomes.csv")
    o = o[_valid(o)].copy()
    o["sinhash"] = [bool(HASH.search(_src(g, i))) for g, i in zip(o["group"], o["id"], strict=True)]
    res = {"status": "post-hoc exploratory; heuristic, not a manual audit"}
    for name, sub in (("llm", o[o["group"] != "human"]), ("human", o[o["group"] == "human"])):
        a, b = sub[sub["sinhash"]], sub[~sub["sinhash"]]
        t = stats.two_proportion(int(a["diverged"].sum()), len(a), int(b["diverged"].sum()), len(b))
        res[f"sinhash_{name}"] = {
            "n_hash": len(a), "div_hash": round(float(a["diverged"].mean()), 6),
            "n_nohash": len(b), "div_nohash": round(float(b["diverged"].mean()), 6),
            "odds_ratio": round(t.odds_ratio, 6), "or_ci": [round(t.or_lo, 6), round(t.or_hi, 6)],
            "test": t.test, "p": t.p,
            "auc": round(stats.auc(sub["diverged"].astype(int), sub["sinhash"].astype(float)), 6)}
        d = sub[sub["diverged"]]
        res[f"root_cause_{name}"] = {k: int(v) for k, v in d.apply(_cause, axis=1).value_counts().items()}
        res[f"root_cause_{name}"]["total"] = len(d)
    res["root_cause_rule"] = ORDER
    audit = config.DATA / "audit" / "labels.json"
    if audit.exists():  # manual 20-case audit (single rater), counts only
        labels = json.loads(audit.read_text(encoding="utf-8"))["labels"]
        res["audit"] = dict(pd.Series([x["audit_label"] for x in labels]).value_counts()
                            .astype(int).to_dict(), total=len(labels))
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8"))
    numbers["posthoc"] = res
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
