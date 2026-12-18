void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime * 0.1;
    float freq = 10.0 + sin(t * 0.1) * 5.0;
    float amp = 0.5 + sin(t * 0.01) * 0.5;

    float x = uv.x * freq;
    float y = uv.y * freq;

    float r = sin(x + t) * amp;
    float g = sin(y + t) * amp;
    float b = sin(x + y + t) * amp;

    fragColor = vec4(r, g, b, 1.0);
}