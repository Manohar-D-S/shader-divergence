"""Single source of truth: paths, seeds, thresholds."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "data"
PROMPTS_FILE = DATA / "prompts" / "prompts.jsonl"
GENERATED = DATA / "generated"
HUMAN = DATA / "human"
FRAMES = DATA / "frames"
RESULTS = DATA / "results"
CACHE = DATA / "llm_cache" / "ctx4096"  # num_ctx is part of generation settings

SEED = 1234
BOOTSTRAP_RESAMPLES = 10_000
LLM_TEMPERATURE = 0.2

# Rendering
SIZE = (256, 256)
TIMES = (0.5, 2.0, 5.0)
RENDER_TIMEOUT_S = 20

# Divergence definition (frozen in docs/ANALYSIS_PLAN.md at WP8)
FLIP_THRESHOLD = 0.02
PIXEL_THRESHOLD = 8 / 255
PIXEL_FRACTION_THRESHOLD = 0.01
FLIP_SWEEP = (0.01, 0.02, 0.05)
PIXEL_SWEEP = (4 / 255, 8 / 255, 16 / 255)

N_VARIANTS = 20
N_CONTROL_PER_CATEGORY = 10

MODELS = ("qwen2.5-coder:7b", "llama3.1:8b")

# Frozen at prereg-v1 (Gate D): primary lint rules; others reported separately
PRIMARY_RULES = ("UB02_NORMALIZE_ZERO", "UB03_DIV_BY_VAR", "UB05_DOMAIN_ACOS_ASIN",
                 "UB06_ATAN_ZERO", "UB09_ARRAY_OOB", "UB10_INT_OVERFLOW_HASH",
                 "UB11_NONCONST_LOOP", "UB12_SMOOTHSTEP_EDGES")
BACKENDS = ("A", "C-sw", "C-gpu")
REPAIR_REF_BACKEND = "C-gpu"
