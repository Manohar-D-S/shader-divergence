"""Build colab/colab_bundle.zip: the code + prompts the Colab notebook needs (no data)."""
from __future__ import annotations

import zipfile

from sdiv import config

FILES = ["scripts/run_generate.py", "data/prompts/prompts.jsonl", "data/results/.keep"]


def main() -> None:
    out = config.ROOT / "colab" / "colab_bundle.zip"
    (config.RESULTS / ".keep").touch()
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
        for f in sorted((config.ROOT / "src" / "sdiv").rglob("*.py")):
            z.write(f, f.relative_to(config.ROOT).as_posix())
        for rel in FILES:
            z.write(config.ROOT / rel, rel)
    print(out, out.stat().st_size, "bytes")


if __name__ == "__main__":
    main()
