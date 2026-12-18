void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec2 c = vec2(sin(iTime), cos(iTime));
    vec2 z = vec2(0.0);

    for (int i = 0; i < 10; i++) {
        z = (z * z) + c;
        if (length(z) > 2.0) {
            break;
        }
    }

    vec3 col = vec3(0.0);
    col += 0.5 * sin(z.x * 10.0 + iTime);
    col += 0.3 * sin(z.y * 10.0 + iTime);
    col += 0.2 * sin(z.x * 20.0 + iTime);

    fragColor = vec4(col, 1.0);
}