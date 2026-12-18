"""End-to-end smoke test (plan Section 7): 3 prompts x 2 mock "models" (fixed shader
strings) plus a small human group, through render -> pairs -> outcomes -> numbers -> figures.
Also checks that the analysis is reproducible: identical numbers.json across two runs."""
import json
import time

import pandas as pd
import pytest

from sdiv import config
from sdiv.analysis.divergence import compute_numbers
from sdiv.analysis.figures import all_figures
from sdiv.lint import ALL_RULES, lint
from sdiv.pipeline import outcomes, pair_table, render_corpus

pytestmark = [pytest.mark.gpu, pytest.mark.browser, pytest.mark.slow]

SOLID = "void mainImage(out vec4 f, in vec2 p){ f = vec4(0.2, 0.4, 0.6, 1.0); }"
GRAD = "void mainImage(out vec4 f, in vec2 p){ f = vec4(p / iResolution.xy, 0.5, 1.0); }"
HASH = ("float h(vec2 p){ return fract(sin(dot(p, vec2(12.9898, 78.233)) * 1e4) * 43758.5453); }\n"
        "void mainImage(out vec4 f, in vec2 p){ f = vec4(vec3(h(p + iTime * 1e3)), 1.0); }")
BROKEN = "void mainImage(out vec4 f, in vec2 p){ f = vec4(nope); }"
NORM = ("void mainImage(out vec4 f, in vec2 p){ vec2 d = normalize(p - iResolution.xy * 0.5);"
        " f = vec4(d * 0.5 + 0.5, 0.0, 1.0); }")
ITEMS = [("m1", "a", SOLID), ("m1", "b", HASH), ("m1", "c", NORM),
         ("m2", "a", GRAD), ("m2", "b", BROKEN), ("m2", "c", HASH),
         ("human", "h1", NORM), ("human", "h2", SOLID), ("human", "h3", GRAD)]


def _run(backends):
    rows = render_corpus(ITEMS, backends)
    pairs = pair_table(rows)
    out = outcomes(rows, pairs)
    flags = []
    for g, i, code in ITEMS:
        c = {f"flag_{r.id}": 0 for r in ALL_RULES}
        for fl in lint(code):
            c[f"flag_{fl.rule_id}"] += 1
        flags.append({"group": g, "id": i, **c})
    out = out.merge(pd.DataFrame(flags), on=["group", "id"])
    out["category"] = "smoke"
    out["is_control"] = False
    out["n_primary"] = out[[f"flag_{r}" for r in config.PRIMARY_RULES]].sum(axis=1)
    return out, pairs


def test_pipeline_end_to_end(tmp_path, monkeypatch):
    from sdiv.render import available_backends

    backends = tuple(b for b in config.BACKENDS if b in available_backends())
    assert len(backends) >= 2
    monkeypatch.setattr(config, "FRAMES", tmp_path / "frames")
    t0 = time.time()
    out, pairs = _run(backends)
    numbers = compute_numbers(out, pairs, resamples=500)
    assert numbers["rq1"]["m2"]["all_failed"] == 1            # BROKEN never compiles
    assert numbers["rq1"]["m1"]["n_valid"] == 3
    assert not out.set_index(["group", "id"]).loc[("m1", "a"), "diverged"]  # solid colour
    all_figures(numbers, out, None, [], tmp_path / "fig")
    assert (tmp_path / "fig" / "fig_divergence.png").exists()
    # reproducibility: second analysis pass on the same results gives identical JSON
    again = compute_numbers(out, pairs, resamples=500)
    assert json.dumps(numbers, sort_keys=True) == json.dumps(again, sort_keys=True)
    assert time.time() - t0 < 120
