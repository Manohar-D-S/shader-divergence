# Pre-registration v2: precision idioms in LLM-generated GLSL

Frozen at git tag `prereg-v2`, before any H1 rendering and before any new generation.
Based on the owner's v2 plan (2026-11-30), adjusted as follows:
- all numbers are corrected after the FLIP fix (see DECISIONS.md);
- the freeze comes before H1, not after it;
- the idiom definition is extended after the audit found a variant with no `fract`.

The v1 prereg (`prereg-v1`) and its results stand. They are cited as the exploratory
basis for v2.

## Basis from v1 (after the FLIP fix)
- LLM divergence 15.4% (qwen 26.2%, llama 4.7%); human 48.7%.
- Sin-hash users diverge in 96% of cases (24/25), against 8.1% (22/273) for non-users
  (post-hoc, LLM shaders).
- The v1 8-rule UB linter has CV AUC 0.575, i.e. it does not predict divergence.
- Manual audit (20 cases): sin-hash 12, imperceptible 6, chaotic iteration 1,
  unexplained 1.

## Fixes applied before any v2 run (not hypotheses)
1. **Human count reconciled.** `run_full` counts diverged shaders over all rows; RQ1 uses
   valid rows only. The 1-shader difference is the nondeterministic human shader. Documented.
2. **`HW_PERFORMANCE`.** The wrapper defines `#define HW_PERFORMANCE 1`, as Shadertoy does.
   All v2 rendering uses this wrapper version. v1 numbers are not recomputed with it.
3. **Outcomes reported together.** Compile failure, compile mismatch and visual
   divergence are always reported side by side.
4. **Divergence definition unchanged from v1** and primary: FLIP > 0.02 OR more than 1% of
   pixels differ by > 8/255, with the corrected FLIP (inputs in [0, 1]). The threshold
   sweep is sensitivity only.

## Idiom definition (frozen; used by H1 to H3)
A shader is a **sin-hash user** if, after comments are stripped, it contains either:
- **(P1)** `fract(` whose argument contains `sin(` or `cos(` together with a numeric
  literal ≥ 100 (`fract` is what makes it a hash, even with a modest multiplier); or
- **(P2)** `sin(` or `cos(` whose own argument contains a numeric literal ≥ 1000, outside
  any P1 match. This is the audit's variant with no `fract`; plain waves such as
  `sin(x*100.0)` are not matched.

The thresholds were set on v1 data, which is exploratory. On v1 the detector marks 26 LLM
shaders (96.2% diverge, against 7.7% of the rest) and 30 human shaders. Implementation:
`src/sdiv/idiom.py`, tests in `tests/test_idiom.py`.

Detection includes forms wrapped in a function or a `#define` macro: a user function whose
body matches P1 or P2 marks the shader. The detector is implemented and unit-tested
before tagging, and is frozen with the tag.

## Hypotheses

### H1: causal intervention (primary; existing shaders, no new generation)
- **Population.** All v1 shaders (LLM and human) that are sin-hash users and render
  validly in arm (a): 26 LLM + 30 human on v1, before arm-specific exclusions.
- **Arms.** Every arm is a scripted, deterministic source rewrite; no LLM is involved.
  - **(a) Original.**
  - **(b) Range-reduced.** In every matched idiom, the `sin`/`cos` argument X becomes
    `mod(X, 6.28318530718)`.
  - **(c) Sine-free.** Every matched idiom is replaced by a 32-bit integer hash
    (PCG-style, via `floatBitsToUint`) of the same argument, giving the same output range
    [0, 1).
- **Outcome.** Cross-renderer divergence *within* each arm (v1 definition). It is never
  similarity to the original image, because (c) changes the noise pattern by design.
- **Primary test.** Exact McNemar, (a) vs (c), paired over shaders valid in both arms;
  alpha 0.05 (Holm across H1 to H5).
- **Prediction.** Divergence in (c) is no higher than the non-user baseline (8.1%) and is
  significantly lower than in (a). Arm (b) is reported as secondary, with no directional
  prediction.
- **Checks.** 5 rewrites per arm are inspected by hand for unintended changes beyond the
  hash. Rewrites that fail to compile are counted per arm.
- **If H1 fails,** the paper becomes "sin-hash correlates with divergence but is not shown
  to be the mechanism".

### H2: confirmatory prevalence and effect (primary; new data)
On fresh generations (see Data), sin-hash users diverge more often than non-users.
- **Prediction.** Odds ratio ≥ 5.
- **Tests.** Fisher exact, plus logistic regression of divergence on idiom use, adjusted
  for model (fixed effect) and lines of code.

### H3: one-rule linter (secondary)
The idiom detector, used as a classifier, reaches AUC ≥ 0.75 on the H2 data and beats the
v1 8-rule linter. The pre-specified comparison is a DeLong test of correlated AUCs. Both
linters are frozen at the tag.

### H4: not a one-GPU artifact (secondary)
After dropping backend A, at least half of the sin-hash users' divergence remains
(C-sw vs C-gpu). All pairwise divergence matrices are reported. Any added renderer is
declared in DECISIONS.md before its run.

### H5: materiality (secondary, descriptive)
A divergent shader is **noise-only** if it no longer diverges after an 8×8 box low-pass on
both frames, and **structural** otherwise. The structural share is reported for sin-hash
users vs others. The audit's "imperceptible" class (≤ 2/255 levels) is reported as a
separate row.

### Secondary, descriptive only
- Flag rate per 100 lines of code, LLM vs human, plus a comparison with length-matched
  human shaders.
- Per-model divergence with 95% CIs. Differences between models are not interpreted
  causally.

## Data and design (H2 to H5)
- **Prompts.** The v1 set plus 200 new prompts, written and frozen at this tag in
  `data/prompts/prompts_v2.jsonl`. The new prompts over-represent noise and randomness
  (grain, fire, clouds, Voronoi, particles, sparkle, static).
- **Models.**
  - Declared: qwen2.5-coder:7b, llama3.1:8b, gemma2:9b,
    deepseek-coder-v2:16b-lite-instruct-q4_K_M (all via Ollama 0.34.0).
  - Before the v2 tag, deepseek must pass a stability check (10 generations with no
    server error). If it fails, codegemma:7b replaces it, and this is logged before
    generation.
  - No API model is used (owner decision).
- **Sampling.** 5 samples per prompt at temperature 0.7, with seeds 1234–1238.
  num_ctx 4096 and num_predict 2048 as in v1.
- **Size target.** At least 500 valid shaders, aiming for 1000. With about 8% idiom use,
  that gives roughly 40–80 idiom users.
- **Exclusions.** Same as v1 (no mainImage, truncated, iChannel/iMouse/texture), counted
  per model.
- **Renderers.** A, C-sw, C-gpu as in v1, plus any renderer declared before its run.

## Analysis rules
- Primary: H1, H2. Secondary: H3 to H5. Holm correction across H1 to H5.
- Anything not listed here is labelled exploratory.
- Null and negative results are reported as they come out.

## Decision rules
- **If H1 succeeds,** lead with the intervention and the one-rule linter, with LLM
  prevalence as the motivation.
- **If H1 fails,** lead with the measurement (prevalence, per-model gap, compile
  mismatch) and the negative result on linter predictiveness.

## Known risks
- Three renderers on one laptop.
- The H1 rewrites could change semantics beyond the hash; this is checked by hand.
- H2 could be underpowered if idiom use is lower at temperature 0.7.
- deepseek-v2-lite exceeds the 6 GB VRAM and may be slow or unstable.
