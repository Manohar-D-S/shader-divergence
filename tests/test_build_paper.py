import pytest

from sdiv.paper import render_template

NUM = {"rq1": {"qwen": {"rate": 0.27183, "n_valid": 11}}, "rq2": {"p": 0.000012}}


def test_substitutes_with_format():
    out = render_template("Rate {{rq1.qwen.rate:pct}} of {{rq1.qwen.n_valid}}; p {{rq2.p:p}}.", NUM)
    assert out == "Rate 27.2% of 11; p = 1.2e-05."


def test_missing_key_fails():
    with pytest.raises(KeyError, match="rq1.llama.rate"):
        render_template("{{rq1.llama.rate:pct}}", NUM)


def test_float_default_three_decimals():
    assert render_template("{{rq1.qwen.rate}}", NUM) == "0.272"


def test_list_index():
    assert render_template("{{ci.1:pct}}", {"ci": [0.1, 0.25]}) == "25.0%"
    with pytest.raises(KeyError):
        render_template("{{ci.5}}", {"ci": [0.1]})


def test_p_value_zero_underflow():
    assert render_template("{{p:p}}", {"p": 0.0}) == "< 1e-15"


def test_sci_format_for_values_too_small_for_default():
    # the default (3-decimal) format would render this as "0.000"
    assert render_template("{{x:sci}}", {"x": 5.075777880847454e-05}) == "5.1e-05"
