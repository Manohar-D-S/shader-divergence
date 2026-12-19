# shader-divergence (`sdiv`)

Do LLM-generated GLSL fragment shaders render differently on different renderers, and can
a static undefined-behaviour (UB) linter tell which ones will?

**Headline:** 15.4% of LLM shaders that compile on all three renderers diverge (95% CI 11.4-19.5%):
qwen 26.2%, llama 4.7%, human 29.6%. A pre-specified 8-rule UB linter does **not** predict divergence
(CV AUC 0.58), and linter-guided repair does not reduce it. Post hoc, the `fract(sin(x)*43758.5453)` hash
idiom is strongly associated with divergence in LLM shaders (26 users, 96.2% diverge, vs 7.7% of the other
272), but explains only 53.8% of all diverging shaders. A 230-prompt held-out replication (prompt set frozen before generation)
reproduces the main findings. All numbers come from `paper/numbers.json` and `analysis/robustness/`.

> **Provenance.** This repository is a single-commit snapshot of a private development history, so it cannot by
> itself timestamp the analysis plan. In that private history the analysis plans carry git tags, and the
> dates are: `prereg-v1` / `docs/ANALYSIS_PLAN.md`, 2026-11-30, committed after the LLM shaders were generated
> (2026-11-29) and a pilot render but before the full render-and-analysis run; `prereg-v2` /
> `docs/ANALYSIS_PLAN_v2.md`, 2026-12-14, before any H1 rendering; `holdout-v1`, 2026-12-17, before held-out generation.
> Those tags and the history are held by the authors and are not reproduced here. The analysis-plan files were named `PREREG*.md` in that history, and their headings keep that original wording. Comments such as "frozen at
> prereg-v2" in the code refer to those tags.

## Layout

| Path | What |
|---|---|
| `src/sdiv/` | package: prompts, generation + cache, wrapper, renderers, metrics, linter, pipeline, analysis |
| `src/sdiv/render/` | subprocess render workers: native GL (moderngl), Chromium WebGL2 (Playwright) |
| `src/sdiv/lint/` | token-level GLSL UB linter (rules UB01–UB12) |
| `scripts/` | `run_generate`, `run_pilot`, `run_full`, `run_analysis`, `run_repair`, `run_posthoc`, `run_sensitivity`, `build_numbers` |
| `data/` | prompts, LLM cache, generated and human shaders, results (frames are regenerated) |
| `paper/` | `numbers.json`: the frozen results file every number is read from |
| `analysis/robustness/` | post-hoc checks: software versions, FLIP PPD sensitivity, float64 reference renderer, per-model idiom rates, prompt-clustered bootstrap, precision query, held-out replication |
| `docs/` | `ANALYSIS_PLAN.md` / `ANALYSIS_PLAN_v2.md` (analysis plans, frozen before the corresponding runs; see Provenance) |

## Reproduce

```powershell
py -3.13 -m venv .venv
.venv\Scripts\python -m pip install -e ".[dev]"
.venv\Scripts\python -m playwright install chromium
$env:OPENBLAS_NUM_THREADS = "1"
C:\msys64\mingw64\bin\mingw32-make.exe all
```

`all` also runs `robustness`. The held-out render is a separate target, `make holdout`. `env_versions.py` and
`precision_query.py` record the host's own drivers, so their CSVs will differ on another machine.

The committed LLM cache means no model calls are needed. Regenerating from scratch needs
Ollama 0.34.0 with `qwen2.5-coder:7b` and `llama3.1:8b` (seed 1234, temperature 0.2,
num_ctx 4096).

Requirements: Windows with an OpenGL 3.3 driver; Chromium via Playwright; an NVIDIA GPU
for the `C-gpu` renderer.

## Tests

```powershell
.venv\Scripts\python -m pytest -q                       # everything available
.venv\Scripts\python -m pytest -q -m "not gpu"          # CPU-only machines
```

## Rules this repo follows

- Every reported number comes from `paper/numbers.json` or a CSV in `analysis/robustness/`.
- The analysis plan was frozen before the full run. Later analyses are labelled post-hoc.
- Seeds and thresholds live in `src/sdiv/config.py`.

## Citing and license

Archived on Zenodo: https://doi.org/10.5281/zenodo.25409748 (v1.0.0; concept DOI for all versions: 10.5281/zenodo.25409747).

Code, prompts and analysis: MIT (`LICENSE`). Third-party material (Shadertoy shaders, IEEE template,
model outputs) is listed in `NOTICE`. Citation metadata: `CITATION.cff`.
