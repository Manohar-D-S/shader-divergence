"""Reviewer item 5: build a fresh, non-overlapping held-out prompt set for a replication run.

Same 10 categories and the same neutral frame/subject prompt *structure* as
`src/sdiv/prompts.py`'s original 200 (+30 control) prompts, but with entirely new wording:
new frame templates and new subject phrasings, so no prompt text in the output overlaps
`data/prompts/prompts.jsonl`. Same proportions as the original set:
  * 10 categories x 20 variants (5 frames x 4 subjects) = 200 main prompts
  * 3 of those categories also get 10 robustness-control variants each = 30 control prompts
    (230 total, same shape as config.N_VARIANTS / config.N_CONTROL_PER_CATEGORY)

Writes data/prompts/holdout_prompts.jsonl. Never touches data/prompts/prompts.jsonl.
"""
from __future__ import annotations

import json
import re
from pathlib import Path

from sdiv import config
from sdiv.prompts import CONTROL_SUFFIX, Prompt, SUBJECTS, _norm

OUT_PATH = config.DATA / "prompts" / "holdout_prompts.jsonl"

# New frame templates: same neutral "describe the shader + constraint" structure as
# src/sdiv/prompts.py's FRAMES, different wording.
HOLDOUT_CONSTRAINT = (
    "Only iTime and iResolution may be used as inputs; do not use textures, iMouse, or "
    "multiple passes. Reply with the full GLSL source."
)
HOLDOUT_FRAMES = (
    "Write a GLSL fragment shader (mainImage(out vec4 fragColor, in vec2 fragCoord), "
    "Shadertoy style) that depicts {s}. " + HOLDOUT_CONSTRAINT,
    "Produce a Shadertoy-compatible GLSL shader with a mainImage entry point rendering {s}. "
    + HOLDOUT_CONSTRAINT,
    "Please write a GLSL mainImage(out vec4 fragColor, in vec2 fragCoord) function that "
    "draws {s}. " + HOLDOUT_CONSTRAINT,
    "Could you produce a one-pass Shadertoy shader depicting {s}, changing over time? "
    + HOLDOUT_CONSTRAINT,
    "Write an eye-catching animated GLSL shader of {s}. Use Shadertoy's mainImage signature. "
    + HOLDOUT_CONSTRAINT,
)

# Same 10 category keys as src/sdiv/prompts.py's SUBJECTS, new subject phrasings per category
# (4 each, matched 1:1 in spirit with the original subjects but worded differently).
SUBJECTS_HOLDOUT: dict[str, tuple[str, ...]] = {
    "plasma": ("a pulsing sine-wave plasma field", "a multicolor interference plasma glow",
               "a spiraling rainbow plasma pattern", "a dim, slowly shifting neon plasma"),
    "noise_clouds": ("drifting fbm clouds across the sky", "layered soft cloud noise",
                     "a rolling bank of procedural clouds", "marbled, domain-warped cloud noise"),
    "sdf_raymarching": ("a raymarched sphere resting on a floor plane",
                        "a raymarched spinning cube with soft shadowing",
                        "a raymarched torus lit with basic shading",
                        "a raymarched scene of merging metaball blobs"),
    "fractals": ("a slowly zooming Mandelbrot fractal", "an evolving Julia set fractal",
                 "a Burning Ship style fractal", "a symmetric kaleidoscope IFS fractal"),
    "tunnel_warp": ("a continuous neon-lit tunnel flight", "a warp-speed hyperspace tunnel",
                    "a rotating polar-coordinate tunnel effect", "a throbbing wormhole tunnel"),
    "water_ripples": ("rippling concentric waves on water", "a glossy pool surface with caustics",
                      "raindrops landing on a water surface", "a rolling ocean wave surface"),
    "fire_smoke": ("a flickering campfire flame", "plumes of smoke rising upward",
                   "a tall column of burning flame", "glowing embers with drifting smoke"),
    "voronoi_cells": ("animated Voronoi-style cells", "glowing-edged cellular noise",
                      "a crystalline Voronoi mosaic pattern", "shifting Worley noise cells"),
    "color_grading": ("a procedural gradient with vignette and tone mapping",
                      "a scene with film grain and chromatic aberration",
                      "a filmic-tonemapped HDR gradient",
                      "an animated color-graded pattern with a soft bloom glow"),
    "geometric_patterns": ("a spinning tiled geometric motif", "an animated hex-grid pattern",
                           "a Truchet-tile style pattern", "a concentric op-art polygon pattern"),
}

CONTROL_CATEGORIES_HOLDOUT = {"ctrl_plasma": "plasma", "ctrl_sdf": "sdf_raymarching",
                              "ctrl_noise": "noise_clouds"}


def build_holdout_prompts() -> list[Prompt]:
    out: list[Prompt] = []
    for cat, subjects in SUBJECTS_HOLDOUT.items():
        for i, (frame, subj) in enumerate((f, s) for f in HOLDOUT_FRAMES for s in subjects):
            out.append(Prompt(id=f"ho_{cat}_{i:02d}", category=cat,
                              text=frame.format(s=subj), is_control=False))
    for cat, base in CONTROL_CATEGORIES_HOLDOUT.items():
        pairs = [(f, s) for f in HOLDOUT_FRAMES for s in SUBJECTS_HOLDOUT[base]][
            : config.N_CONTROL_PER_CATEGORY]
        for i, (frame, subj) in enumerate(pairs):
            out.append(Prompt(id=f"ho_{cat}_{i:02d}", category=cat,
                              text=frame.format(s=subj) + CONTROL_SUFFIX, is_control=True))
    return out


def check_no_overlap(holdout: list[Prompt], original_path: Path) -> None:
    orig_texts = {
        _norm(json.loads(line)["text"])
        for line in original_path.read_text(encoding="utf-8").splitlines() if line
    }
    holdout_texts = [_norm(p.text) for p in holdout]
    dupes_within = len(holdout_texts) != len(set(holdout_texts))
    overlap = sorted(set(holdout_texts) & orig_texts)
    if dupes_within:
        raise ValueError("duplicate prompt text within the holdout set")
    if overlap:
        raise ValueError(f"{len(overlap)} holdout prompt(s) exactly duplicate original text: "
                          f"{overlap[:3]}")


def main() -> None:
    prompts = build_holdout_prompts()
    ids = [p.id for p in prompts]
    assert len(set(ids)) == len(ids), "duplicate holdout ids"
    check_no_overlap(prompts, config.PROMPTS_FILE)

    n_main = sum(not p.is_control for p in prompts)
    n_ctrl = sum(p.is_control for p in prompts)
    cats = sorted({p.category for p in prompts if not p.is_control})
    orig_cats = sorted(SUBJECTS.keys())
    assert cats == orig_cats, f"category set mismatch: {cats} vs {orig_cats}"

    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    OUT_PATH.write_text("\n".join(p.model_dump_json() for p in prompts) + "\n", encoding="utf-8")
    print(f"{len(prompts)} holdout prompts written to {OUT_PATH} "
          f"({n_main} main, {n_ctrl} control, categories={cats})")


if __name__ == "__main__":
    main()
