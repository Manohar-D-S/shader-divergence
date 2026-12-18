"""WP7 pilot: 20 main prompts (2 per category) x qwen2.5-coder, plus the human corpus as
the benign-control noise floor. Writes data/results/pilot*.csv and prints the Gate C numbers."""
from __future__ import annotations

from sdiv import config
from sdiv.generate import cached_call, extract_code, ollama_call
from sdiv.lint import lint
from sdiv.pipeline import outcomes, pair_table, render_corpus
from sdiv.prompts import load_prompts
from sdiv.render import available_backends
from sdiv.wrap import prefilter

MODEL = config.MODELS[0]
GROUP = MODEL.replace(":", "_")


def pilot_items() -> tuple[list[tuple[str, str, str]], dict]:
    ps = [p for p in load_prompts() if not p.is_control and p.id.endswith(("_00", "_10"))]
    items, reasons = [], {}
    for p in ps:
        res = cached_call(MODEL, p.text, config.LLM_TEMPERATURE, config.SEED, ollama_call)
        ex = extract_code(res["text"])
        reason = ex.reason if ex.code is None else (prefilter(ex.code) or "ok")
        reasons[p.id] = reason
        if reason == "ok":
            items.append((GROUP, p.id, ex.code))
    return items, reasons


def human_items() -> list[tuple[str, str, str]]:
    return [("human", f.stem, f.read_text(encoding="utf-8")) for f in sorted(config.HUMAN.glob("*.glsl"))]


def main() -> None:
    backends = available_backends()
    print("backends:", backends)
    llm, reasons = pilot_items()
    items = llm + human_items()
    rows = render_corpus(items, backends)
    pairs = pair_table(rows)
    out = outcomes(rows, pairs)
    flags = {(g, i): len(lint(c)) for g, i, c in items}
    out["n_flags"] = [flags[(g, i)] for g, i in zip(out["group"], out["id"], strict=True)]
    rows.to_csv(config.RESULTS / "pilot_rows.csv", index=False)
    pairs.to_csv(config.RESULTS / "pilot_pairs.csv", index=False)
    out.to_csv(config.RESULTS / "pilot.csv", index=False)
    print("extraction:", reasons)
    valid = ~out["nondeterministic"] & ~out["compile_mismatch"] & ~out["all_failed"]
    for grp, g in out.groupby(out["group"] == "human"):
        name = "human" if grp else GROUP
        v = g[valid.loc[g.index]]
        print(f"{name}: n={len(g)} valid={len(v)} diverged={int(v['diverged'].sum())} "
              f"mismatch={int(g['compile_mismatch'].sum())} allfail={int(g['all_failed'].sum())} "
              f"nondet={int(g['nondeterministic'].sum())} flagged={int((g['n_flags'] > 0).sum())}")
    h = out[(out["group"] == "human") & (out["n_flags"] == 0) & valid]
    print(f"benign control (human, 0 flags): n={len(h)} diverged={int(h['diverged'].sum())}")


if __name__ == "__main__":
    main()
