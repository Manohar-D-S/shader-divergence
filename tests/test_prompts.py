import pytest

from sdiv import prompts


def test_counts_and_controls():
    ps = prompts.build_prompts()
    main = [p for p in ps if not p.is_control]
    ctrl = [p for p in ps if p.is_control]
    assert len(main) == 200
    assert len(ctrl) == 30
    assert {p.category for p in main} == set(prompts.SUBJECTS)
    assert all(sum(p.category == c for p in main) == 20 for c in prompts.SUBJECTS)
    assert {p.category for p in ctrl} == set(prompts.CONTROL_CATEGORIES)


def test_unique_and_validate():
    ps = prompts.build_prompts()
    prompts.validate(ps)
    with pytest.raises(ValueError):
        prompts.validate(ps + [ps[0]])


def test_neutral_main_prompts():
    for p in prompts.build_prompts():
        has_hint = any(w in p.text.lower() for w in ("nan", "division by zero", "robust"))
        assert has_hint == p.is_control


def test_roundtrip(tmp_path):
    f = tmp_path / "p.jsonl"
    written = prompts.write_prompts(f)
    assert prompts.load_prompts(f) == written


def test_v2_prompts_200_unique_and_disjoint_from_v1():
    from sdiv.prompts import _norm, build_prompts, build_prompts_v2

    v2 = build_prompts_v2()
    assert len(v2) == 200 and not any(p.is_control for p in v2)
    assert len({p.id for p in v2}) == 200 and all(p.id.startswith("v2_") for p in v2)
    v1_text = {_norm(p.text) for p in build_prompts()}
    assert len({_norm(p.text) for p in v2}) == 200
    assert not v1_text & {_norm(p.text) for p in v2}
    for p in v2:  # neutral wording: no hint about hashing, precision or robustness
        low = p.text.lower()
        assert not any(w in low for w in ("hash", "precision", "robust", "nan", "portable"))
