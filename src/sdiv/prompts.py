"""Prompt generation + validation (frame x subject templates; neutral wording)."""
from __future__ import annotations

import json
import re
from pathlib import Path

from pydantic import BaseModel

from sdiv import config

CONSTRAINT = (
    "Use only iTime and iResolution as inputs; no textures, no iMouse, no multipass. "
    "Return the complete GLSL code."
)
FRAMES = (
    "Write a Shadertoy fragment shader with mainImage(out vec4 fragColor, in vec2 fragCoord) "
    "that renders {s}. " + CONSTRAINT,
    "Create a Shadertoy-style GLSL shader (mainImage entry point) showing {s}. " + CONSTRAINT,
    "I need a GLSL mainImage(out vec4 fragColor, in vec2 fragCoord) shader for {s}. " + CONSTRAINT,
    "Give me a single-pass Shadertoy shader of {s}, animated over time. " + CONSTRAINT,
    "Implement a visually appealing animated shader: {s}. Define mainImage as in Shadertoy. "
    + CONSTRAINT,
)
SUBJECTS: dict[str, tuple[str, ...]] = {
    "plasma": ("a classic sine-wave plasma", "a colorful interference plasma",
               "a swirling rainbow plasma", "a slow neon plasma field"),
    "noise_clouds": ("fractal-noise clouds drifting across the sky", "soft fbm cloud layers",
                     "a billowing cloudscape", "marble-like domain-warped noise"),
    "sdf_raymarching": ("a raymarched sphere over a plane", "a raymarched rotating cube with soft shadows",
                        "a raymarched torus with simple lighting", "a raymarched blobby metaball scene"),
    "fractals": ("a zooming Mandelbrot set", "an animated Julia set", "a Burning Ship fractal",
                 "a kaleidoscopic IFS fractal"),
    "tunnel_warp": ("an endless neon tunnel fly-through", "a hyperspace warp tunnel",
                    "a twisting polar-coordinate tunnel", "a pulsing wormhole"),
    "water_ripples": ("concentric water ripples", "a shimmering pool surface with caustics",
                      "rain drops on water", "an ocean wave surface"),
    "fire_smoke": ("a flickering campfire", "rising smoke plumes", "a burning flame column",
                   "a glowing ember field with smoke"),
    "voronoi_cells": ("animated Voronoi cells", "a cellular noise pattern with glowing edges",
                      "a crystal-like Voronoi mosaic", "moving Worley noise cells"),
    "color_grading": ("a procedural gradient with tone mapping and vignette",
                      "a scene with chromatic aberration and film grain",
                      "an HDR gradient with filmic tonemapping", "a color-graded animated pattern with bloom-like glow"),
    "geometric_patterns": ("a rotating tiled geometric pattern", "an animated hexagonal grid",
                           "a truchet tile pattern", "an op-art concentric polygon pattern"),
}
CONTROL_CATEGORIES = {"ctrl_plasma": "plasma", "ctrl_sdf": "sdf_raymarching", "ctrl_noise": "noise_clouds"}
CONTROL_SUFFIX = " Make sure the shader is robust: avoid NaN, Inf, and division by zero."


class Prompt(BaseModel):
    id: str
    category: str
    text: str
    is_control: bool


def _norm(text: str) -> str:
    return re.sub(r"\s+", " ", text.lower()).strip()


def build_prompts() -> list[Prompt]:
    out: list[Prompt] = []
    for cat, subjects in SUBJECTS.items():
        for i, (frame, subj) in enumerate((f, s) for f in FRAMES for s in subjects):
            out.append(Prompt(id=f"{cat}_{i:02d}", category=cat, text=frame.format(s=subj),
                              is_control=False))
    for cat, base in CONTROL_CATEGORIES.items():
        pairs = [(f, s) for f in FRAMES for s in SUBJECTS[base]][: config.N_CONTROL_PER_CATEGORY]
        for i, (frame, subj) in enumerate(pairs):
            out.append(Prompt(id=f"{cat}_{i:02d}", category=cat,
                              text=frame.format(s=subj) + CONTROL_SUFFIX, is_control=True))
    return out


def validate(prompts: list[Prompt]) -> None:
    ids = [p.id for p in prompts]
    if len(set(ids)) != len(ids):
        raise ValueError("duplicate ids")
    texts = [_norm(p.text) for p in prompts]
    if len(set(texts)) != len(texts):
        raise ValueError("duplicate prompt text")


# PREREG v2: 200 new prompts (frozen at prereg-v2). They over-represent noise and
# randomness so that idiom use is exercised; wording stays neutral, as in v1.
SUBJECTS_V2: dict[str, tuple[str, ...]] = {
    "film_grain": ("an old film look with animated grain", "a noisy analog photo effect",
                   "a grainy black-and-white movie frame", "a dusty vintage projector image"),
    "tv_static": ("analog TV static", "a flickering broken TV screen with snow",
                  "a glitchy VHS signal", "a CRT screen with scanlines and noise"),
    "starfield": ("a twinkling starfield", "a sky full of sparkling stars",
                  "glittering sparkles on a dark background", "a field of randomly blinking lights"),
    "particles": ("drifting dust particles in light beams", "floating fireflies at night",
                  "a swarm of glowing particles", "rising sparks from a forge"),
    "fire_v2": ("a roaring bonfire with sparks", "flames licking upwards on a dark screen",
                "a burning torch flame", "a plasma fireball"),
    "clouds_v2": ("a stormy overcast sky", "fluffy cumulus clouds at sunset",
                  "fog rolling over the screen", "a nebula with swirling gas"),
    "voronoi_v2": ("a cracked dry mud texture", "a stained-glass window pattern",
                   "animated cell membranes", "a honeycomb of shifting cells"),
    "materials": ("a procedural marble texture", "a procedural wood grain texture",
                  "rusty metal with spots", "a speckled granite surface"),
    "weather": ("falling snow", "rain streaks on a window", "a sandstorm",
                "hail falling across the screen"),
    "terrain": ("a procedural mountain landscape from above", "rolling sand dunes",
                "a topographic map with contour lines", "an island map with procedural coastlines"),
}


def build_prompts_v2() -> list[Prompt]:
    return [Prompt(id=f"v2_{cat}_{i:02d}", category=cat, text=frame.format(s=subj), is_control=False)
            for cat, subjects in SUBJECTS_V2.items()
            for i, (frame, subj) in enumerate((f, s) for f in FRAMES for s in subjects)]


def write_prompts(path: Path = config.PROMPTS_FILE) -> list[Prompt]:
    prompts = build_prompts()
    validate(prompts)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(p.model_dump_json() for p in prompts) + "\n", encoding="utf-8")
    return prompts


def load_prompts(path: Path = config.PROMPTS_FILE) -> list[Prompt]:
    return [Prompt(**json.loads(line)) for line in path.read_text(encoding="utf-8").splitlines() if line]


if __name__ == "__main__":
    ps = write_prompts()
    print(len(ps), "prompts written")
