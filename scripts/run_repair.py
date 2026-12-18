"""WP11 / RQ4: one repair round for diverged LLM shaders with >= 1 primary flag.

Arms: "lint" (shader + its primary linter messages) and "generic" (ablation: no messages).
The model that wrote the shader repairs it. Repaired shaders are rendered on all backends;
look preservation = mean FLIP vs the original on config.REPAIR_REF_BACKEND.
Merges an "rq4" block into paper/numbers.json.
"""
from __future__ import annotations

import json

import numpy as np
import pandas as pd

from sdiv import config
from sdiv.analysis import stats
from sdiv.analysis.divergence import _valid
from sdiv.generate import cached_call, extract_code, ollama_call
from sdiv.lint import lint
from sdiv.lint.rules import RULES_BY_ID
from sdiv.metrics import mean_flip
from sdiv.pipeline import load_frame, outcomes, pair_table, render_corpus
from sdiv.wrap import prefilter

MODEL_OF = {m.replace(":", "_").replace("/", "_"): m for m in config.MODELS}
TAIL = ("Fix only these issues without changing what the shader looks like. "
        "Return the complete corrected GLSL code with mainImage, in one code block.")


def prompt(code: str, arm: str) -> str:
    if arm == "generic":
        return ("This Shadertoy shader renders differently on different GPUs. Make it robust to "
                "undefined behaviour in GLSL (NaN, Inf, division by zero, out-of-domain math). "
                f"{TAIL}\n\n```glsl\n{code}\n```")
    msgs = [f"- line {f.line}: {RULES_BY_ID[f.rule_id].message} (`{f.snippet}`)"
            for f in lint(code) if f.rule_id in config.PRIMARY_RULES]
    return ("A linter found undefined-behaviour risks in this Shadertoy shader:\n"
            + "\n".join(msgs) + f"\n{TAIL}\n\n```glsl\n{code}\n```")


def _ok_on_ref(rows: pd.DataFrame, group: str, sid: str) -> bool:
    r = rows[(rows["group"] == group) & (rows["id"] == sid)
             & (rows["backend"] == config.REPAIR_REF_BACKEND)]
    return len(r) > 0 and bool((r["status"] == "ok").all())


def main() -> None:
    out = pd.read_csv(config.RESULTS / "outcomes.csv")
    tgt = out[(out["group"] != "human") & _valid(out) & out["diverged"] & (out["n_primary"] > 0)]
    print(len(tgt), "repair targets")
    res: dict = {"n_targets": len(tgt)}
    for arm in ("lint", "generic"):
        items, status = [], {}
        for r in tgt.itertuples():
            code = (config.GENERATED / r.group / f"{r.id}.glsl").read_text(encoding="utf-8")
            ans = cached_call(MODEL_OF[r.group], prompt(code, arm), config.LLM_TEMPERATURE,
                              config.SEED, ollama_call)
            ex = extract_code(ans["text"])
            st = ex.reason if ex.code is None else (prefilter(ex.code) or "ok")
            status[(r.group, r.id)] = st
            if st == "ok":
                items.append((f"{r.group}__repair_{arm}", r.id, ex.code))
        rows = render_corpus(items, config.BACKENDS)
        o = outcomes(rows, pair_table(rows)) if len(rows) else pd.DataFrame()
        after = {}
        flips = []
        all_rows = pd.read_parquet(config.RESULTS / "results.parquet")
        for g, i, _ in items:
            row = o[(o["group"] == g) & (o["id"] == i)].iloc[0]
            ok = not (row["compile_mismatch"] or row["all_failed"] or row["nondeterministic"])
            after[(g, i)] = bool(row["diverged"]) if ok else None  # ids repeat across models
            orig_g = g.split("__repair_")[0]
            # FLIP only when BOTH renders succeeded now on the reference backend, so a stale
            # PNG left by an earlier run can never be compared
            if _ok_on_ref(rows, g, i) and _ok_on_ref(all_rows, orig_g, i):
                flips.append(np.mean([mean_flip(load_frame(config.REPAIR_REF_BACKEND, orig_g, i, k),
                                                load_frame(config.REPAIR_REF_BACKEND, g, i, k))
                                      for k in range(len(config.TIMES))]))
        assert len(after) == len(items), "repair outcomes must be one per (group, id)"
        fixed = sum(v is False for v in after.values())
        still = sum(v is True for v in after.values())
        res[arm] = {"extracted_ok": sum(s == "ok" for s in status.values()),
                    "extraction_fail": {k: v for k, v in pd.Series(list(status.values()))
                                        .value_counts().items() if k != "ok"},
                    "rendered_valid": fixed + still, "fixed": fixed, "still_diverged": still,
                    "invalid_after_repair": sum(v is None for v in after.values()),
                    "mcnemar_p": round(stats.mcnemar(fixed, 0), 6),
                    "n_unchanged_on_ref": sum(f == 0.0 for f in flips),
                    "n_compared_on_ref": len(flips),
                    "flip_vs_original_median": round(float(np.median(flips)), 6) if flips else None,
                    "flip_vs_original_iqr": [round(float(np.quantile(flips, q)), 6) for q in (.25, .75)]
                    if flips else None}
        print(arm, res[arm])
    p = config.ROOT / "paper" / "numbers.json"
    numbers = json.loads(p.read_text(encoding="utf-8")) if p.exists() else {}
    numbers["rq4"] = res
    p.write_text(json.dumps(numbers, indent=1, sort_keys=True, default=int), encoding="utf-8")


if __name__ == "__main__":
    main()
