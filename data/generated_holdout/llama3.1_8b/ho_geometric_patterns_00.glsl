void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime * 0.1;
    float r = sin(t + uv.x * 10.0) * 0.5 + 0.5;
    float a = sin(t + uv.y * 10.0) * 0.5 + 0.5;

    vec2 p = vec2(r * cos(a), r * sin(a));
    vec2 q = vec2(r * cos(a + 3.14159), r * sin(a + 3.14159));

    vec3 col = vec3(0.0);
    for (int i = 0; i < 10; i++) {
        col += vec3(
            sin(p.x + i * 0.1) * 0.5 + 0.5,
            sin(p.y + i * 0.1) * 0.5 + 0.5,
            sin(q.x + i * 0.1) * 0.5 + 0.5
        );
    }

    col /= 10.0;
    col = pow(col, vec3(2.0));

    fragColor = vec4(col, 1.0);
}