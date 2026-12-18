void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec2 c = vec2(uv.x, uv.y * 2.0 - 1.0);
    vec2 z = c;

    float iterations = 0.0;
    for (int i = 0; i < 256; i++) {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y);
        iterations += 1.0;
        if (length(z) > 4.0) break;
    }

    vec3 col = vec3(0.0);
    if (length(z) > 4.0) {
        col = vec3(1.0, 0.0, 0.0);
    } else {
        col = vec3(sin(iterations * 0.1 + iTime * 0.1), sin(iterations * 0.2 + iTime * 0.2), sin(iterations * 0.3 + iTime * 0.3));
    }

    fragColor = vec4(col, 1.0);
}