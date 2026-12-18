from sdiv import generate as g

SHADER = "void mainImage(out vec4 fragColor, in vec2 fragCoord) {\n  fragColor = vec4(1.0);\n}"


def test_fenced():
    e = g.extract_code(f"Here:\n```glsl\n{SHADER}\n```\nEnjoy")
    assert e.reason == "ok" and "mainImage" in e.code


def test_multiple_blocks_picks_mainimage():
    t = f"```\nint x;\n```\ntext\n```glsl\n{SHADER}\n```"
    assert "mainImage" in g.extract_code(t).code


def test_no_fence_with_prose():
    e = g.extract_code(f"Sure! Here is the code.\n\nfloat h(float x){{return x;}}\n{SHADER}\nHope it helps")
    assert e.code and "float h" in e.code


def test_missing_mainimage():
    e = g.extract_code("```glsl\nvoid main(){}\n```")
    assert e.code is None and e.reason == "no_mainImage"


def test_version_stripped():
    e = g.extract_code(f"```glsl\n#version 330 core\n{SHADER}\n```")
    assert "#version" not in e.code


def test_truncated():
    e = g.extract_code("```glsl\nvoid mainImage(out vec4 c, in vec2 f) {\n c = vec4(1.0);\n")
    assert e.code is None and e.reason == "truncated_or_unbalanced"


def test_cache_zero_calls_second_time(tmp_path):
    calls = []

    def fake(m, p, t, s):
        calls.append(1)
        return {"text": "x", "tokens": 1, "latency_s": 0.1}

    for _ in range(2):
        g.cached_call("m", "p", 0.2, 1, fake, tmp_path)
    assert len(calls) == 1


def test_key_differs():
    assert g.cache_key("m", "p", 0.2, 1) != g.cache_key("m", "p", 0.5, 1)
    assert g.cache_key("m", "p", 0.2, 1) != g.cache_key("m", "p", 0.2, 2)


def test_ollama_call_retries_server_errors(monkeypatch):
    import requests

    from sdiv import generate

    calls = {"n": 0}

    class R:
        def __init__(self, code):
            self.status_code = code

        def raise_for_status(self):
            if self.status_code >= 400:
                raise requests.HTTPError(str(self.status_code), response=self)

        def json(self):
            return {"response": "ok", "eval_count": 1}

    def fake_post(*a, **k):
        calls["n"] += 1
        return R(500 if calls["n"] < 3 else 200)

    monkeypatch.setattr(generate.requests, "post", fake_post)
    monkeypatch.setattr(generate.time, "sleep", lambda s: None)
    assert generate.ollama_call("m", "p", 0.2, 1)["text"] == "ok"
    assert calls["n"] == 3
