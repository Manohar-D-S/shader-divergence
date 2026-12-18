PY ?= .venv/Scripts/python

.PHONY: setup test prompts generate human pilot full analyze repair posthoc sensitivity reviewer_items holdout all

setup:
	py -3.13 -m venv .venv
	$(PY) -m pip install -e ".[dev]"
	$(PY) -m playwright install chromium

test:
	$(PY) -m pytest -q

prompts:
	$(PY) -m sdiv.prompts

generate:  # needs Ollama with qwen2.5-coder:7b and llama3.1:8b; cached, so re-runs are free
	$(PY) scripts/run_generate.py

human:
	$(PY) -m sdiv.human_corpus

pilot:
	$(PY) scripts/run_pilot.py

full:
	$(PY) scripts/run_full.py

analyze:
	$(PY) scripts/run_analysis.py

repair:
	$(PY) scripts/run_repair.py

posthoc:
	$(PY) scripts/run_posthoc.py

sensitivity:
	$(PY) scripts/run_sensitivity.py

# Post-hoc checks added after the frozen run. Read-only on frozen results.
# env_versions.py and precision_query.py read the live machine/GPU, so their CSVs reflect the host.
reviewer_items:
	$(PY) analysis/reviewer_items/env_versions.py
	$(PY) analysis/reviewer_items/flip_ppd_sensitivity.py
	$(PY) analysis/reviewer_items/reference_renderer.py
	$(PY) analysis/reviewer_items/reference_renderer_range.py
	$(PY) analysis/reviewer_items/per_model_idiom.py
	$(PY) analysis/reviewer_items/cluster_bootstrap.py
	$(PY) analysis/reviewer_items/precision_query.py

# Held-out replication (tag holdout-v1). Uses the committed data/llm_cache_holdout, so no model calls;
# renders ~650 shaders, so it is NOT part of `all`. Prompts come from make_holdout_prompts.py (already committed).
holdout:
	$(PY) analysis/reviewer_items/run_holdout.py

all: test prompts generate human pilot full analyze repair posthoc sensitivity analyze reviewer_items
