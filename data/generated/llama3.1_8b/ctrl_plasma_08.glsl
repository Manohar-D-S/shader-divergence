uniform float iTime;
uniform vec2 iResolution;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime * 10.0;
    float freq = 10.0;
    float amp = 0.5;
    float phase = 0.0;

    vec3 col = vec3(0.0);

    for (int i = 0; i < 10; i++) {
        float x = uv.x + (uv.y + sin((uv.x + t) * freq + phase)) * 0.1;
        float y = uv.y + (uv.x + sin((uv.y + t) * freq + phase)) * 0.1;
        float z = sin((uv.x + uv.y + t) * freq + phase);

        col += vec3(
            sin(x * 10.0 + t) * amp,
            sin(y * 10.0 + t) * amp,
            sin(z * 10.0 + t) * amp
        );

        phase += 0.1;
    }

    col = col * 0.1 + 0.5;

    fragColor = vec4(col, 1.0);
}