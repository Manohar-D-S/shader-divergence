"""Reviewer item 1: software/driver versions for Sec. III's reproducibility note.
Collects what is queryable programmatically on this Windows machine; anything not
queryable without touching the live renderer/GPU state is left as an explicit TODO
rather than guessed. Writes analysis/reviewer_items/env_versions.csv.
"""
from __future__ import annotations

import csv
import importlib.metadata
import platform
import subprocess
import sys
from pathlib import Path

OUT = Path(__file__).parent / "env_versions.csv"


def _run(cmd: list[str]) -> str | None:
    try:
        out = subprocess.run(cmd, capture_output=True, text=True, timeout=15)
        return out.stdout.strip() if out.returncode == 0 else None
    except (OSError, subprocess.SubprocessError):
        return None


def _pkg_version(name: str) -> str | None:
    try:
        return importlib.metadata.version(name)
    except importlib.metadata.PackageNotFoundError:
        return None


def collect() -> list[tuple[str, str]]:
    rows: list[tuple[str, str]] = []
    rows.append(("OS build", platform.platform()))

    win_ver = _run(["powershell", "-NoProfile", "-Command",
                     "(Get-CimInstance Win32_OperatingSystem).Version + ' build ' + "
                     "(Get-CimInstance Win32_OperatingSystem).BuildNumber"])
    rows.append(("Windows version/build", win_ver or "TODO: not queryable in this shell"))

    gpu = _run(["powershell", "-NoProfile", "-Command",
                "Get-CimInstance Win32_VideoController | Select-Object -ExpandProperty Name"])
    rows.append(("GPU(s) (Win32_VideoController Name)", gpu.replace("\n", "; ") if gpu else "TODO"))

    drv = _run(["powershell", "-NoProfile", "-Command",
                "Get-CimInstance Win32_VideoController | Select-Object -ExpandProperty DriverVersion"])
    rows.append(("GPU driver version(s) (Win32_VideoController DriverVersion)",
                 drv.replace("\n", "; ") if drv else "TODO"))

    nvsmi = _run(["nvidia-smi", "--query-gpu=driver_version,name", "--format=csv,noheader"])
    rows.append(("nvidia-smi driver/name", nvsmi or "TODO: nvidia-smi not on PATH or no NVIDIA GPU here"))

    chrome_ver = _run(["powershell", "-NoProfile", "-Command",
                        "(Get-Item 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe')."
                        "VersionInfo.ProductVersion"])
    if not chrome_ver:
        chrome_ver = _run(["powershell", "-NoProfile", "-Command",
                            "(Get-Item (Get-ChildItem -Recurse -Filter chrome.exe "
                            "-Path $env:LOCALAPPDATA -ErrorAction SilentlyContinue | "
                            "Select-Object -First 1).FullName).VersionInfo.ProductVersion"])
    rows.append(("Chrome version", chrome_ver or "TODO: Chrome not found at the usual install paths"))

    try:
        import playwright
        pw_ver = importlib.metadata.version("playwright")
    except ImportError:
        pw_ver = None
    rows.append(("Playwright (drives the Chromium/ANGLE path) version", pw_ver or "TODO"))

    rows.append(("ANGLE backend/version (chrome://gpu, WEBGL_debug_renderer_info)",
                  "TODO: requires live chrome://gpu or a WebGL context read -- "
                  "not available from a headless/batch script; capture manually"))
    try:
        import moderngl
        ctx = moderngl.create_standalone_context()
        gl_info = (f"{ctx.info['GL_VERSION']} / {ctx.info['GL_RENDERER']} / "
                    f"GLSL {ctx.version_code // 100}.{ctx.version_code % 100:02d}")
    except Exception:
        gl_info = "TODO: moderngl context creation failed on this machine"
    rows.append(("Native GL_VERSION/GL_RENDERER/GLSL version (renderer A, Intel)", gl_info))
    rows.append(("SwiftShader version",
                  "TODO: not exposed as a package version; read from the ANGLE/Chromium "
                  "build info (chrome://gpu) on the machine that rendered C-sw"))

    ollama_ver = _run(["ollama", "--version"])
    rows.append(("Ollama version", ollama_ver or "TODO: ollama not on PATH (cache-only run)"))
    qlines = []
    for m in ("qwen2.5-coder:7b", "llama3.1:8b"):
        info = _run(["ollama", "show", m])
        quant = next((ln.split()[-1] for ln in (info or "").splitlines() if "quantization" in ln), "TODO")
        qlines.append(f"{m}: quantization {quant}")
    rows.append(("Model names/quantisation",
                  "; ".join(qlines) + " -- digests not captured at generation time "
                  "(TODO: add `ollama show <model> --modelfile` digest to run_generate.py for a fresh pull)"))

    rows.append(("Python", sys.version.split()[0]))
    rows.append(("numpy", _pkg_version("numpy") or "TODO"))
    rows.append(("flip_evaluator (FLIP library)", _pkg_version("flip_evaluator") or "TODO"))
    rows.append(("scikit-image", _pkg_version("scikit-image") or "TODO"))
    rows.append(("scipy", _pkg_version("scipy") or "TODO"))
    rows.append(("pandas", _pkg_version("pandas") or "TODO"))
    return rows


def main() -> None:
    rows = collect()
    with open(OUT, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["item", "value"])
        w.writerows(rows)
    print(f"wrote {OUT} ({len(rows)} rows)")


if __name__ == "__main__":
    main()
