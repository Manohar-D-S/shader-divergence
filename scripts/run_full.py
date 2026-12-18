"""WP9 full run: every usable LLM shader (both models) + human corpus on the prereg backends.

Outputs (data/results/): results.parquet (one row per shader x backend x t), pairs.parquet,
outcomes.csv (one row per shader, with per-rule lint counts), env.json (renderer strings).
Resumable: frames are cached by a hash of the wrapped source.
"""
from __future__ import annotations

import datetime as dt
import json
import platform

import pandas as pd

from sdiv import config
from sdiv.lint import ALL_RULES, lint
from sdiv.pipeline import outcomes, pair_table, render_corpus
from sdiv.prompts import load_prompts
from sdiv.render import get_renderer


def items() -> list[tuple[str, str, str]]:
    gen = pd.read_csv(config.RESULTS / "generation.csv")
    out = []
    for r in gen[gen["status"] == "ok"].itertuples():
        grp = r.model.replace(":", "_").replace("/", "_")
        out.append((grp, r.id, (config.GENERATED / grp / f"{r.id}.glsl").read_text(encoding="utf-8")))
    out += [("human", f.stem, f.read_text(encoding="utf-8"))
            for f in sorted(config.HUMAN.glob("*.glsl"))]
    return out


def write_env() -> None:
    env = {"date": dt.datetime.now().isoformat(timespec="seconds"),
           "os": platform.platform(), "python": platform.python_version(),
           "models": list(config.MODELS), "renderers": {}}
    for b in config.BACKENDS:
        r = get_renderer(b)
        env["renderers"][b] = r.renderer_string
        r.close()
    (config.RESULTS / "env.json").write_text(json.dumps(env, indent=1), encoding="utf-8")


def lint_table(its: list[tuple[str, str, str]]) -> pd.DataFrame:
    rows = []
    for g, i, code in its:
        counts = {f"flag_{r.id}": 0 for r in ALL_RULES}
        for f in lint(code):
            counts[f"flag_{f.rule_id}"] += 1
        rows.append({"group": g, "id": i, **counts})
    return pd.DataFrame(rows)


def main() -> None:
    write_env()
    its = items()
    print(len(its), "shaders")
    rows = render_corpus(its, config.BACKENDS)
    rows.to_parquet(config.RESULTS / "results.parquet", index=False)
    pairs = pair_table(rows)
    pairs.to_parquet(config.RESULTS / "pairs.parquet", index=False)
    cats = {p.id: (p.category, p.is_control) for p in load_prompts()}
    out = outcomes(rows, pairs).merge(lint_table(its), on=["group", "id"])
    out["category"] = [cats.get(i, ("human", False))[0] if g != "human" else "human"
                       for g, i in zip(out["group"], out["id"], strict=True)]
    out["is_control"] = [cats.get(i, ("", False))[1] if g != "human" else False
                         for g, i in zip(out["group"], out["id"], strict=True)]
    out["n_primary"] = out[[f"flag_{r}" for r in config.PRIMARY_RULES]].sum(axis=1)
    out.to_csv(config.RESULTS / "outcomes.csv", index=False)
    print(out.groupby("group")[["diverged", "compile_mismatch", "all_failed"]].sum())


if __name__ == "__main__":
    main()
