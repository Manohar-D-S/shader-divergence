"""Paper figures (static PNG, print/paper width). Colors: reference categorical slots 1-3,
fixed order by entity (qwen, llama, human); text in ink tokens, recessive grid."""
from __future__ import annotations

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from PIL import Image
from sklearn.metrics import roc_curve

from sdiv import config

SERIES = {"qwen2.5-coder_7b": "#2a78d6", "llama3.1_8b": "#eb6834", "human": "#1baf7a"}
LABEL = {"qwen2.5-coder_7b": "qwen2.5-coder 7B", "llama3.1_8b": "llama3.1 8B", "human": "Human (Shadertoy)"}
INK, INK2, GRID, SURF = "#0b0b0b", "#52514e", "#e4e3df", "#fcfcfb"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": GRID, "axes.labelcolor": INK2,
                     "xtick.color": INK2, "ytick.color": INK2, "text.color": INK,
                     "figure.facecolor": SURF, "axes.facecolor": SURF,
                     "axes.spines.top": False, "axes.spines.right": False})


def _save(fig: plt.Figure, out: Path) -> None:
    out.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(out, dpi=200, bbox_inches="tight")
    plt.close(fig)


def divergence_by_group(numbers: dict, out: Path) -> None:
    groups = [g for g in SERIES if g in numbers["rq1"]]
    fig, ax = plt.subplots(figsize=(3.4, 1.6))
    for k, g in enumerate(groups):
        b = numbers["rq1"][g]
        lo, hi = b["ci"]
        ax.barh(k, b["rate"], height=0.55, color=SERIES[g])
        ax.errorbar(b["rate"], k, xerr=[[b["rate"] - lo], [hi - b["rate"]]], color=INK, capsize=2, lw=1)
        ax.text(hi + 0.01, k, f"{b['rate']:.0%}  (n={b['n_valid']})", va="center", fontsize=8, color=INK2)
    ax.set_yticks(range(len(groups)), [LABEL[g] for g in groups])
    ax.invert_yaxis()
    ax.set_xlim(0, 1)
    ax.set_xlabel("Share of shaders that diverge across renderers (95% CI)")
    ax.xaxis.grid(True, color=GRID, lw=0.6)
    ax.set_axisbelow(True)
    _save(fig, out)


def flag_rates(numbers: dict, out: Path) -> None:
    pr = numbers["rq2"]["per_rule"]
    rules = list(pr)
    y = np.arange(len(rules))
    fig, ax = plt.subplots(figsize=(3.4, 2.6))
    ax.barh(y - 0.2, [pr[r]["llm_rate"] for r in rules], 0.38, color="#2a78d6", label="LLM (both models)")
    ax.barh(y + 0.2, [pr[r]["human_rate"] for r in rules], 0.38, color="#1baf7a", label="Human")
    ax.set_yticks(y, [r.split("_", 1)[1].replace("_", " ").lower() for r in rules])
    ax.invert_yaxis()
    ax.set_xlabel("Share of shaders with >= 1 flag")
    ax.xaxis.grid(True, color=GRID, lw=0.6)
    ax.set_axisbelow(True)
    ax.legend(frameon=False, fontsize=8, loc="lower right")
    _save(fig, out)


def roc(y: np.ndarray, score: np.ndarray, auc: float, out: Path) -> None:
    fpr, tpr, _ = roc_curve(y, score)
    fig, ax = plt.subplots(figsize=(2.6, 2.6))
    ax.plot([0, 1], [0, 1], color=GRID, lw=1, ls="--")
    ax.plot(fpr, tpr, color="#2a78d6", lw=2)
    ax.text(0.55, 0.12, f"CV AUC = {auc:.2f}", color=INK2, fontsize=8)
    ax.set_xlabel("False positive rate")
    ax.set_ylabel("True positive rate")
    _save(fig, out)


def triplet(group: str, sid: str, k: int, a: str, b: str, out: Path) -> None:
    ims = [np.asarray(Image.open(config.FRAMES / bk / group / f"{sid}_t{k}.png")).astype(int)
           for bk in (a, b)]
    diff = np.abs(ims[0] - ims[1]).max(axis=2)
    fig, axs = plt.subplots(1, 3, figsize=(5.2, 1.9))
    for ax, im, title in zip(axs, (ims[0], ims[1], diff), (a, b, "|difference|"), strict=True):
        ax.imshow(im.astype(np.uint8) if im.ndim == 3 else im, cmap=None if im.ndim == 3 else "Greys")
        ax.set_title(title, fontsize=8, color=INK2)
        ax.axis("off")
    fig.suptitle(f"{LABEL.get(group, group)} / {sid}", fontsize=8, color=INK)
    _save(fig, out)


def by_pair(numbers: dict, out: Path) -> None:
    bp = numbers["rq1"].get("by_pair", {})
    pairs = sorted(bp)
    fig, ax = plt.subplots(figsize=(3.4, 1.4))
    ax.barh(range(len(pairs)), [bp[p] for p in pairs], height=0.55, color="#2a78d6")
    for k, p in enumerate(pairs):
        ax.text(bp[p] + 0.005, k, f"{bp[p]:.0%}", va="center", fontsize=8, color=INK2)
    ax.set_yticks(range(len(pairs)), [p.replace("|", " vs ") for p in pairs])
    ax.invert_yaxis()
    ax.set_xlabel("LLM shaders diverging, per renderer pair")
    ax.xaxis.grid(True, color=GRID, lw=0.6)
    ax.set_axisbelow(True)
    _save(fig, out)


def sweep_tradeoff(numbers: dict, out: Path) -> None:
    """Divergence rate vs. fidelity cost (mean FLIP vs. the unmodified original) across the
    floor(X*k)/k quantization sweep, k=0.1..16 - the review's requested curve in place of a
    single (divergence, fidelity) point for arm (e)."""
    sweep_div = numbers["h1_continuous_metrics"]["quantization_sweep"]
    sweep_fid = numbers["h1_sweep_fidelity"]
    ks = ["k0_1", "k0_25", "k0_5", "k1_0", "k2_0", "k4_0", "k8_0", "k16_0"]
    labels = ["0.1", "0.25", "0.5", "1", "2", "4", "8", "16"]
    div = [sweep_div[k]["all"]["diverged_rate"] for k in ks]
    fid = [sweep_fid[k]["mean_flip_vs_original"] for k in ks]
    fig, ax = plt.subplots(figsize=(3.8, 2.8))
    ax.plot(fid, div, "-o", color="#2a78d6", ms=4)
    # k=2,4,8,16 cluster tightly in fidelity cost; alternate the label side so they don't
    # overlap, instead of a fixed offset for every point.
    for n, (x, y, lbl) in enumerate(zip(fid, div, labels, strict=True)):
        dy = 7 if n % 2 == 0 else -11
        ax.annotate(f"k={lbl}", (x, y), textcoords="offset points", xytext=(0, dy),
                   fontsize=7, color=INK2, ha="center")
    ax.set_xlabel("Fidelity cost: mean FLIP vs. unmodified original")
    ax.set_ylabel("Divergence rate (cross-renderer)")
    ax.set_ylim(0, 1)
    ax.xaxis.grid(True, color=GRID, lw=0.6)
    ax.yaxis.grid(True, color=GRID, lw=0.6)
    ax.set_axisbelow(True)
    _save(fig, out)


def all_figures(numbers: dict, outcomes: pd.DataFrame, oof: tuple | None, examples: list,
                outdir: Path) -> None:
    divergence_by_group(numbers, outdir / "fig_divergence.png")
    flag_rates(numbers, outdir / "fig_flags.png")
    by_pair(numbers, outdir / "fig_pairs.png")
    if oof is not None:
        roc(*oof, outdir / "fig_roc.png")
    for n, (g, sid, k, a, b) in enumerate(examples, 1):
        triplet(g, sid, k, a, b, outdir / f"fig_example{n}.png")
