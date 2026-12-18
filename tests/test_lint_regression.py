"""Regression corpus (plan Section 7): 20 real LLM shaders with reviewed expected flags."""
import json
from pathlib import Path

import pytest

from sdiv.lint import lint

FIX = Path(__file__).parent / "fixtures"
CASES = json.loads((FIX / "lint_expected.json").read_text(encoding="utf-8"))["shaders"]


@pytest.mark.parametrize("case", CASES, ids=[c["file"] for c in CASES])
def test_lint_matches_reviewed_expectation(case):
    src = (FIX / "lint_shaders" / case["file"]).read_text(encoding="utf-8")
    assert [[f.rule_id, f.line] for f in lint(src)] == case["expected"]


@pytest.mark.xfail(strict=True, reason="frozen linter flags function definitions named like "
                   "built-ins (post-prereg known issue; 2 of 579 shaders, no effect on results)")
def test_function_definition_is_not_a_call():
    src = "vec3 normalize(vec3 v) { return v; }\nvoid mainImage(out vec4 c, in vec2 p) { c = vec4(1.0); }"
    assert not any(f.rule_id == "UB02_NORMALIZE_ZERO" and f.line == 1 for f in lint(src))
