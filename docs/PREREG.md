# Pre-registered analysis plan (prereg-v1, frozen 2026-11-30)

Frozen before the full run (WP9). Any later change is logged in DECISIONS.md and labelled
post-hoc in the paper. Null or negative results are reported as such.

## Data
- LLM shaders: 230 prompts (200 main in 10 categories x 20; 30 robustness controls), two local
  models via Ollama 0.34.0 (`qwen2.5-coder:7b`, `llama3.1:8b`, 4-bit), temperature 0.2,
  seed 1234, num_ctx 4096, one sample each. Usable after extraction + prefilter:
  qwen 216, llama 220 (exclusions counted: no_mainImage, truncated, uses_iChannel).
- Human shaders: 130 Shadertoy programs from `Vipitis/Shadereval-experiments-dev`
  (ShaderMatch eval set) after the iMouse/iChannel/texture prefilter.

## Backends
A = native GL 3.3 (Intel UHD, Windows driver); C-sw = Chromium WebGL2 / ANGLE SwiftShader;
C-gpu = Chromium WebGL2 / ANGLE D3D11 on NVIDIA RTX 4050. B (Mesa llvmpipe, WSL2) is
excluded: it needs a sudo package install in WSL that was not done. Renderer strings go in
data/results/env.json. 256x256, t in {0.5, 2.0, 5.0}, RGBA8 readback, alpha forced to 1.

## Harness preprocessing (applied identically to every shader)
Redeclarations of iTime/iResolution/iFrame and line-leading global `out vec4 X;` are
blanked (line numbers kept). Both are harness artifacts found in the pilot.

## Outcomes per shader
- **Diverged**: among backends where it rendered, for any t and any backend pair,
  mean FLIP > 0.02 OR fraction of pixels with any channel |diff| > 8/255 is > 1%.
- **Compile mismatch**: compiles on >= 1 but not all backends. Reported separately; excluded
  from the divergence denominator; a sensitivity analysis counts it as diverged.
- **All failed**: no backend compiles. Counted, excluded.
- **Nondeterministic**: two renders on one backend differ. Excluded and counted.
- **Timeout** (20 s): counted as a failure on that backend.

## Primary lint rules (Gate D, labels in data/lint_validation/labels.json)
UB02, UB03, UB05, UB06, UB09, UB10, UB11, UB12. Dropped (precision < 50%), reported
separately: UB01, UB04, UB07, UB08. "Flagged" = at least 1 primary flag.

## RQ1: divergence rate
Per model (and human, for reference): rate with a 95% percentile bootstrap CI (10,000
resamples, seed 1234). Breakdowns: by backend pair, by category, by t; compile-mismatch rate.
Harness noise floor: repeated same-backend renders and the harness control shaders must
show 0 divergence. If not, results are flagged as untrustworthy.

## RQ2: UB risk, LLM vs human
Flag rate (>= 1 primary flag) and mean primary flags per shader. Pooled LLM vs human:
two-proportion z-test (Fisher exact if any expected cell < 5), odds ratio with 95% CI.
Per-rule comparison with Holm-Bonferroni across the 8 primary rules, alpha 0.05.
Sensitivity: main prompts vs robustness-control prompts (same test).

## RQ3: do flags predict divergence?
Unit: valid shaders (LLM + human pooled; also LLM-only). Features: per-rule primary flag
counts. Stratified 5-fold CV logistic regression (seed 1234); report mean AUC and the
per-rule single-feature AUC. Precision/recall at a threshold picked on training folds only.
Unflagged-group divergence rate is reported as the "unexplained by primary rules" baseline.

## RQ4: repair
Shaders that diverged AND have >= 1 primary flag: one repair call with the linter messages;
ablation: one call with a generic "make this robust to undefined behaviour" prompt.
Before/after divergence with an exact McNemar test; look preservation = FLIP between
original and repaired on backend C-gpu (A is the outlier backend); repair compile failures
are counted.

## Sensitivity sweeps (reported, not used for the primary claims)
FLIP threshold {0.01, 0.02, 0.05} x pixel threshold {4, 8, 16}/255; excluding backend A;
compile mismatch counted as diverged.

## Known limitations at freeze
Only 3 backends (one shared NVIDIA/Intel host). Lint labels come from one rater (the model).
The human corpus is small and ShaderMatch-selected. Root-cause categories are assigned after
seeing the data, so they are descriptive, not confirmatory.
