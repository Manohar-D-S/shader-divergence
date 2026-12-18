"""Generates paper/figures/fig_sweep_tradeoff.png (the quantization-sweep divergence-vs-
fidelity curve, 2026-12-15 review item 3) from numbers.json. No new rendering."""
from __future__ import annotations

import json

from sdiv import config
from sdiv.analysis.figures import sweep_tradeoff


def main() -> None:
    numbers = json.loads((config.ROOT / "paper" / "numbers.json").read_text(encoding="utf-8"))
    sweep_tradeoff(numbers, config.ROOT / "paper" / "figures" / "fig_sweep_tradeoff.png")
    print("paper/figures/fig_sweep_tradeoff.png written")


if __name__ == "__main__":
    main()
