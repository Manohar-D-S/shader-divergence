"""WP3: human Shadertoy baseline from the ShaderMatch evaluation set.

Source: huggingface.co/datasets/Vipitis/Shadereval-experiments-dev (467 reference programs
from Shadertoy, each with its own `license` field). Original `Vipitis/Shadertoys` returned
HTTP 401 on 2026-11-29 (see DECISIONS.md).
Filter steps (counts logged): drop duplicate ids -> prefilter (no iChannel/iMouse/texture/
iDate) -> seeded sample of HUMAN_N.
"""
from __future__ import annotations

import io
import json
import random
import re

import pandas as pd
import requests

from sdiv import config
from sdiv.wrap import prefilter

URL = ("https://huggingface.co/datasets/Vipitis/Shadereval-experiments-dev/resolve/main/"
       "data/test-00000-of-00001.parquet")
HUMAN_N = 200
SAFE_ID = re.compile(r"[A-Za-z0-9_-]{1,64}")  # ids come from remote data; used as filenames
RESERVED = {"con", "prn", "aux", "nul", *(f"com{i}" for i in range(1, 10)),
            *(f"lpt{i}" for i in range(1, 10))}  # Windows device names


def build() -> dict:
    raw = config.HUMAN / "raw.parquet"
    if not raw.exists():
        raw.parent.mkdir(parents=True, exist_ok=True)
        r = requests.get(URL, timeout=120)
        r.raise_for_status()
        raw.write_bytes(r.content)
    df = pd.read_parquet(io.BytesIO(raw.read_bytes()))
    log = {"source": URL, "n_raw": len(df)}
    df = df[df["id"].astype(str).map(lambda i: bool(SAFE_ID.fullmatch(i)) and i.lower() not in RESERVED)]
    log["n_safe_id"] = len(df)
    df = df.drop_duplicates("id")
    df = df[~df["id"].str.lower().duplicated(keep=False)]  # case-insensitive filesystem
    log["n_unique_id"] = len(df)
    df = df.assign(reject=df["image_code"].map(prefilter))
    log["rejects"] = df["reject"].value_counts().to_dict()
    df = df[df["reject"].isna()]
    log["n_in_scope"] = len(df)
    ids = sorted(df["id"])
    keep = set(random.Random(config.SEED).sample(ids, min(HUMAN_N, len(ids))))
    df = df[df["id"].isin(keep)].sort_values("id")
    log["n_sampled"] = len(df)
    for row in df.itertuples():
        (config.HUMAN / f"{row.id}.glsl").write_text(row.image_code, encoding="utf-8")
    df[["id", "author", "license"]].to_csv(config.HUMAN / "manifest.csv", index=False)
    log["licenses"] = df["license"].value_counts().to_dict()
    (config.RESULTS / "human_corpus.json").write_text(json.dumps(log, indent=1, default=str))
    return log


if __name__ == "__main__":
    print(json.dumps(build(), indent=1, default=str))
