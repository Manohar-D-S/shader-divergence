"""WP2: generate one shader per (prompt, model). Resumable via the on-disk LLM cache.

Usage: python scripts/run_generate.py [--limit N] [--models m1,m2]
Writes data/generated/<model>/<id>.glsl and data/results/generation.csv.
"""
from __future__ import annotations

import argparse
import csv
import datetime as dt

from tqdm import tqdm

from sdiv import config
from sdiv.generate import cached_call, extract_code, ollama_call
from sdiv.prompts import load_prompts
from sdiv.wrap import prefilter


def safe(model: str) -> str:
    return model.replace(":", "_").replace("/", "_")


def run(models: list[str], limit: int | None) -> None:
    prompts = load_prompts()[:limit] if limit else load_prompts()
    out_csv = config.RESULTS / "generation.csv"
    config.RESULTS.mkdir(parents=True, exist_ok=True)
    rows = []
    for model in models:
        d = config.GENERATED / safe(model)
        d.mkdir(parents=True, exist_ok=True)
        for p in tqdm(prompts, desc=model):
            res = cached_call(model, p.text, config.LLM_TEMPERATURE, config.SEED, ollama_call)
            ex = extract_code(res["text"])
            reason = ex.reason if ex.code is None else (prefilter(ex.code) or "ok")
            if ex.code is not None:
                (d / f"{p.id}.glsl").write_text(ex.code, encoding="utf-8")
            rows.append({"model": model, "id": p.id, "category": p.category,
                         "is_control": p.is_control, "status": reason,
                         "tokens": res["tokens"], "latency_s": round(res["latency_s"], 2),
                         "date": dt.date.today().isoformat()})
    with out_csv.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    ok = sum(r["status"] == "ok" for r in rows)
    print(f"{ok}/{len(rows)} usable shaders -> {out_csv}")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int)
    ap.add_argument("--models", default=",".join(config.MODELS))
    a = ap.parse_args()
    run(a.models.split(","), a.limit)
