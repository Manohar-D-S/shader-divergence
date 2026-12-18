void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime * 0.1;
    float freq = 10.0 + sin(t * 0.1) * 5.0;
    float amp = 0.5 + sin(t * 0.01) * 0.5;
    float phase = sin(t * 0.001) * 3.14;

    float x = uv.x * freq + phase;
    float y = uv.y * freq + phase;

    float s = sin(x) + sin(y);
    s *= 0.5 + sin(t * 0.1) * 0.5;

    vec3 col = vec3(s, s, s);
    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}