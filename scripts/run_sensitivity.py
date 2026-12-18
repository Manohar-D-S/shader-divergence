"""Pre-registered sensitivity sweeps (PREREG): FLIP {0.01,0.02,0.05} x pixel {4,8,16}/255 on
LLM divergence rates, plus the primary definition with backend A excluded.
Writes numbers.json["sensitivity"]."""
from __future__ import annotations

import json

import numpy as np
import pandas as pd
from tqdm import tqdm

from sdiv import config
from sdiv.analysis.divergence import _valid
from sdiv.pipeline import load_frame


def pixel_fracs(pairs: pd.DataFrame) -> pd.DataFrame:
    """Recompute pixel fractions for every swept pixel threshold (exact-zero for equal hashes)."""
    out = {f"pf_{round(p * 255)}": [] for p in config.PIXEL_SWEEP}
    for r in tqdm(pairs.itertuples(), total=len(pairs), desc="sweep"):
        if r.max_abs == 0:
            for col in out.values():
                col.append(0.0)
            continue
        b1, b2 = r.pair.split("|")
        k_t = list(config.TIMES).index(r.t)
        d = np.abs(load_frame(b1, r.group, r.id, k_t)[..., :3].astype(np.int16)
                   - load_frame(b2, r.group, r.id, k_t)[..., :3].astype(np.int16)).max(axis=2)
        for p in config.PIXEL_SWEEP:
            out[f"pf_{round(p * 255)}"].append(float((d > round(p * 255)).mean()))
    return pairs.assign(**out)


def rate(pairs: pd.DataFrame, ids: pd.DataFrame, flip_thr: float, pf_col: str,
         exclude: str | None = None) -> float:
    p = pairs.merge(ids, on=["group", "id"])
    if exclude:
        p = p[~p["pair"].str.contains(exclude, regex=False)]
    div = ((p["flip"] > flip_thr) | (p[pf_col] > config.PIXEL_FRACTION_THRESHOLD))
    per = p.assign(div=div).groupby(["group", "id"])["div"].any()
    per = per.reindex(pd.MultiIndex.from_frame(ids), fill_value=False)
    return round(float(per.mean()), 6)


def main() -> None:
    out = pd.read_csv(config.RESULTS / "outcomes.csv")
    pairs = pixel_fracs(pd.read_parquet(config.RESULTS / "pairs.parquet"))
    res = {}
    for name, sel in (("llm", out["group"] != "human"), ("human", out["group"] == "human")):
        ids = out[sel & _valid(out)][["group", "id"]]
        grid = {f"flip{f}_px{round(p * 255)}": rate(pairs, ids, f, f"pf_{round(p * 255)}")
                for f in config.FLIP_SWEEP for p in config.PIXEL_SWEEP}
        res[name] = {"grid": grid, "min": min(grid.values()), "max": max(grid.values()),
                     "excluding_A": rate(pairs, ids, config.FLIP_THRESHOLD, "pf_8", exclude="A|")}
    path = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(path.read_text(encoding="utf-8"))
    numbers["sensitivity"] = res
    path.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
