void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime * 0.1;
    float amp = 0.5 + 0.5 * sin(t);
    float freq = 10.0 + 10.0 * sin(t + 0.1);
    float off = 0.1 + 0.1 * sin(t + 0.2);

    vec3 col = vec3(0.0);
    for (int i = 0; i < 8; i++) {
        float f = freq * float(i);
        float a = amp * float(i);
        float o = off * float(i);
        col += vec3(
            sin(f * uv.x + o) * a,
            sin(f * uv.y + o) * a,
            sin(f * (uv.x + uv.y) + o) * a
        );
    }

    col = col / 8.0;
    col = col * 0.5 + 0.5;
    col = clamp(col, 0.0, 1.0);

    fragColor = vec4(col, 1.0);
}