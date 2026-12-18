"""Render a corpus on every backend, then derive per-shader divergence outcomes.

Per (group, id, backend): rendered twice (determinism check); frames saved as PNG under
data/frames/<backend>/<group>/<id>_t<k>.png; a JSON record cached next to them so runs
are resumable. Outcome rules (PREREG):
  * compile_mismatch: compiles on some available backends, fails on others (separate outcome).
  * nondeterministic: any backend's two renders differ -> excluded from divergence, counted.
  * diverged: among backends where it rendered ok, any t and any pair exceeds a threshold.
"""
from __future__ import annotations

import hashlib
import itertools
import json
from collections.abc import Iterable
from pathlib import Path

import numpy as np
import pandas as pd
from PIL import Image
from tqdm import tqdm

from sdiv import config
from sdiv.metrics import PairMetrics, is_divergent, pair_metrics
from sdiv.render import get_renderer


def _paths(backend: str, group: str, sid: str) -> tuple[Path, Path]:
    d = config.FRAMES / backend / group
    return d / f"{sid}.json", d


def render_corpus(items: Iterable[tuple[str, str, str]], backends: tuple[str, ...],
                  wrap_version: str = "v1") -> pd.DataFrame:
    """items: (group, id, code). Returns one row per (group, id, backend, t)."""
    items = list(items)
    for b in backends:
        todo = [it for it in items if not _cached(b, *it, wrap_version)]
        if not todo:
            continue
        # A fresh worker per shader: one heavy shader (human Wdd3zs) left the Intel driver in a
        # state where every later frame in the same process rendered black with no error
        # (found 2026-12-03; 33 human shaders affected). Isolation costs ~1-2 s per shader.
        for group, sid, code in tqdm(todo, desc=f"render {b}"):
            r = get_renderer(b, wrap_version)
            try:
                _render_one(r, b, group, sid, code)
            finally:
                r.close()
    rows = []
    for b, (group, sid, _) in itertools.product(backends, items):
        rec = json.loads(_paths(b, group, sid)[0].read_text(encoding="utf-8"))
        rows.extend(rec["rows"])
    return pd.DataFrame(rows)


def _src_hash(backend: str, code: str, version: str = "v1") -> str:
    """Hash of the exact wrapped source, so wrapper or shader changes force a re-render."""
    from sdiv.render import _cmd
    from sdiv.wrap import wrap

    key = f"{backend}|{config.TIMES}|{config.SIZE}|{wrap(code, _cmd(backend)[1], version)}"
    return hashlib.sha256(key.encode()).hexdigest()[:16]


def _cached(backend: str, group: str, sid: str, code: str, version: str = "v1") -> bool:
    js = _paths(backend, group, sid)[0]
    if not js.exists():
        return False
    try:
        rec = json.loads(js.read_text(encoding="utf-8"))
    except (ValueError, OSError):
        return False  # corrupt record: re-render
    return rec.get("src_hash") == _src_hash(backend, code, version)


def _render_one(r, backend: str, group: str, sid: str, code: str) -> None:
    js, d = _paths(backend, group, sid)
    d.mkdir(parents=True, exist_ok=True)
    a = r.render(code)
    b = r.render(code) if a.status == "ok" else a
    nondet = a.status != b.status or any(
        not np.array_equal(x, y) for x, y in zip(a.frames, b.frames, strict=False))
    rows = []
    for k, t in enumerate(config.TIMES):
        row = {"group": group, "id": sid, "backend": backend, "t": t, "status": a.status,
               "log": a.log[:500], "nondeterministic": bool(nondet),
               "renderer": r.renderer_string, "seconds": round(a.seconds, 3),
               "hash": None, "nan": None, "inf": None}
        if a.status == "ok":
            png = d / f"{sid}_t{k}.png"
            Image.fromarray(a.frames[k][..., :3]).save(png)
            row["hash"] = hashlib.sha256(a.frames[k].tobytes()).hexdigest()[:16]
            row["nan"] = a.nan[k] if a.nan is not None else None
            row["inf"] = a.inf[k] if a.inf is not None else None
        rows.append(row)
    js.write_text(json.dumps({"src_hash": _src_hash(backend, code, r.wrap_version), "rows": rows}),
                  encoding="utf-8")


def load_frame(backend: str, group: str, sid: str, k: int) -> np.ndarray:
    img = np.asarray(Image.open(config.FRAMES / backend / group / f"{sid}_t{k}.png"))
    return np.dstack([img, np.full(img.shape[:2], 255, np.uint8)])


def pair_table(rows: pd.DataFrame) -> pd.DataFrame:
    """Metrics for every backend pair and t where both rendered ok (identical hash -> exact zero)."""
    ok = rows[rows["status"] == "ok"]
    out = []
    for (group, sid), g in tqdm(ok.groupby(["group", "id"]), desc="pairs"):
        for k, t in enumerate(config.TIMES):
            gt = g[g["t"] == t].set_index("backend")
            for b1, b2 in itertools.combinations(sorted(gt.index), 2):
                if gt.at[b1, "hash"] == gt.at[b2, "hash"]:
                    m = {"flip": 0.0, "ssim": 1.0, "pixel_frac": 0.0, "max_abs": 0}
                else:
                    pm = pair_metrics(load_frame(b1, group, sid, k), load_frame(b2, group, sid, k))
                    m = pm.__dict__
                out.append({"group": group, "id": sid, "t": t, "pair": f"{b1}|{b2}", **m})
    return pd.DataFrame(out)


def outcomes(rows: pd.DataFrame, pairs: pd.DataFrame,
             flip_thr: float = config.FLIP_THRESHOLD,
             frac_thr: float = config.PIXEL_FRACTION_THRESHOLD) -> pd.DataFrame:
    """One row per shader. `frac_thr` applies to pairs' pixel_frac (pixel threshold fixed at
    pair-table time); sweeps over the pixel threshold recompute the pair table."""
    per = rows.groupby(["group", "id", "backend"]).agg(
        status=("status", "first"), nondet=("nondeterministic", "any"),
        nan=("nan", lambda s: s.fillna(0).sum()), inf=("inf", lambda s: s.fillna(0).sum()))
    out = []
    for (group, sid), g in per.groupby(level=[0, 1]):
        st = g["status"]
        n_ok = int((st == "ok").sum())
        p = pairs[(pairs["group"] == group) & (pairs["id"] == sid)] if len(pairs) else pairs
        div = bool(len(p)) and any(
            is_divergent(PairMetrics(r.flip, r.ssim, r.pixel_frac, r.max_abs), flip_thr, frac_thr) for r in p.itertuples())
        out.append({
            "group": group, "id": sid, "n_ok": n_ok, "n_backends": len(st),
            "all_failed": n_ok == 0, "compile_mismatch": 0 < n_ok < len(st),
            "timeout_any": bool((st == "timeout").any()), "nondeterministic": bool(g["nondet"].any()),
            "nan_px": int(g["nan"].sum()), "inf_px": int(g["inf"].sum()),
            "max_flip": float(p["flip"].max()) if len(p) else np.nan,
            "max_pixel_frac": float(p["pixel_frac"].max()) if len(p) else np.nan,
            "diverged": div,
        })
    return pd.DataFrame(out)

