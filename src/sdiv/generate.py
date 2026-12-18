"""LLM generation: disk cache, robust code extraction, Ollama client."""
from __future__ import annotations

import hashlib
import json
import re
import time
from collections.abc import Callable
from dataclasses import dataclass
from pathlib import Path

import requests

from sdiv import config

OLLAMA_URL = "http://localhost:11434/api/generate"
FENCE = re.compile(r"```[a-zA-Z0-9_+-]*\n(.*?)```", re.DOTALL)
MAIN_RE = re.compile(r"\bvoid\s+mainImage\s*\(")
VERSION_RE = re.compile(r"^\s*#\s*version\b.*$", re.MULTILINE)


@dataclass(frozen=True)
class Extraction:
    code: str | None
    reason: str  # "ok" or rejection reason


def _balanced(code: str) -> bool:
    return code.count("{") == code.count("}") and code.count("(") == code.count(")")


def extract_code(text: str) -> Extraction:
    blocks = FENCE.findall(text)
    if not blocks and text.count("```") == 1:  # unterminated fence (truncated)
        blocks = [text.split("```", 1)[1].split("\n", 1)[-1]]
    candidates = [b for b in blocks if MAIN_RE.search(b)]
    if candidates:
        code = max(candidates, key=len)
    elif not blocks and MAIN_RE.search(text):
        start = MAIN_RE.search(text).start()
        pre = text[:start]
        # keep preceding helper code: from first line that looks like GLSL
        lines = pre.splitlines()
        keep = next((i for i, ln in enumerate(lines)
                     if re.match(r"\s*(#|uniform|const|float|vec[234]|int|mat[234]|void|precision)\b", ln)),
                    len(lines))
        code = "\n".join(lines[keep:] + [text[start:]])
    else:
        return Extraction(None, "no_mainImage")
    code = VERSION_RE.sub("", code).strip()
    if not _balanced(code):
        return Extraction(None, "truncated_or_unbalanced")
    return Extraction(code, "ok")


def cache_key(model: str, prompt: str, temperature: float, seed: int) -> str:
    ph = hashlib.sha256(prompt.encode()).hexdigest()
    return hashlib.sha256(f"{model}|{ph}|{temperature}|{seed}".encode()).hexdigest()


def cached_call(model: str, prompt: str, temperature: float, seed: int,
                call: Callable[[str, str, float, int], dict],
                cache_dir: Path = config.CACHE) -> dict:
    """Return {'text','tokens','latency_s'}; `call` only invoked on cache miss."""
    cache_dir.mkdir(parents=True, exist_ok=True)
    f = cache_dir / f"{cache_key(model, prompt, temperature, seed)}.json"
    if f.exists():
        return json.loads(f.read_text(encoding="utf-8"))
    result = call(model, prompt, temperature, seed)
    f.write_text(json.dumps(result), encoding="utf-8")
    return result


RETRIES, BACKOFF_S = 4, 20


def ollama_call(model: str, prompt: str, temperature: float, seed: int) -> dict:
    """Retries 5xx responses: model loads can fail transiently (CUDA OOM on a 6 GB GPU
    shared with the Chromium renderer). Output is unaffected because the seed is fixed."""
    t0 = time.time()
    for attempt in range(RETRIES):
        r = requests.post(OLLAMA_URL, json={
            "model": model, "prompt": prompt, "stream": False,
            "options": {"temperature": temperature, "seed": seed, "num_predict": 2048,
                        "num_ctx": 4096},
        }, timeout=600)
        if r.status_code < 500 or attempt == RETRIES - 1:
            break
        time.sleep(BACKOFF_S * (attempt + 1))
    r.raise_for_status()
    j = r.json()
    return {"text": j["response"], "tokens": j.get("eval_count", 0),
            "latency_s": time.time() - t0, "model_digest": j.get("model", model)}
