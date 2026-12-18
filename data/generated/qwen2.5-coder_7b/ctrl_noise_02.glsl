void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec3 color = vec3(0.0);

    for (int i = 0; i < 10; i++) {
        float angle = float(i) * 0.3141592653589793;
        vec2 offset = vec2(cos(angle), sin(angle)) * scale * time;
        vec2 p = uv + offset;

        float r = length(p);
        float f = 1.0 / (r * r + 0.01);
        float g = sin(r * 10.0 + time) * f;
        float b = cos(r * 15.0 + time) * f;

        color += vec3(g, b, g) * f * 0.5;
    }

    color = clamp(color, 0.0, 1.0);
    fragColor = vec4(color, 1.0);
}