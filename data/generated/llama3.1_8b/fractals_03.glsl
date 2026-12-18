void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = uv;
    float t = iTime * 0.1;
    float s = 1.0;
    vec2 c = vec2(0.0, 0.0);

    for (int i = 0; i < 8; i++) {
        p = abs(p);
        p = p * s + c;
        s *= 0.7;
        c = vec2(sin(t + i * 0.1), cos(t + i * 0.1));
    }

    vec3 col = vec3(0.0);
    col += 0.1 * sin(p.x * 10.0 + iTime);
    col += 0.1 * sin(p.y * 10.0 + iTime);
    col += 0.1 * sin(p.x * 20.0 + iTime);
    col += 0.1 * sin(p.y * 20.0 + iTime);

    fragColor = vec4(col, 1.0);
}