void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec3 color = vec3(0.0);

    for (int i = 0; i < 3; i++) {
        float angle = float(i) * 2.0 * PI / 3.0;
        vec2 offset = vec2(cos(angle), sin(angle)) * scale;
        vec2 p = uv + offset;
        float dist = length(p);
        float freq = 10.0 + sin(dist * 10.0 + time) * 5.0;
        float glow = sin(dist * freq + time) * 0.5 + 0.5;
        color += vec3(glow) * vec3(1.0, 0.5, 0.0);
    }

    color = clamp(color, 0.0, 1.0);
    fragColor = vec4(color, 1.0);
}