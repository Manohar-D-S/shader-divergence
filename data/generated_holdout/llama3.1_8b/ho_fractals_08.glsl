void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec2 center = vec2(0.0, 0.0);
    float zoom = 1.0 + sin(iTime * 0.1) * 0.1;
    float maxIter = 100.0;

    vec2 c = center + uv * zoom;
    float z = 0.0;
    float r = 0.0;
    int i = 0;

    for (i = 0; i < maxIter; i++) {
        r = dot(z, z);
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (r > 4.0) break;
    }

    float col = float(i) / maxIter;
    fragColor = vec4(vec3(col), 1.0);
}