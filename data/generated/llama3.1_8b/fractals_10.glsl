void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    float a = 0.0;
    float b = 0.0;
    float c = 0.0;
    float d = 0.0;
    float x = 0.0;
    float y = 0.0;
    float i = 0.0;
    float maxIter = 256.0;

    x = 1.5 * (uv.x - 0.5);
    y = 1.5 * (uv.y - 0.5);

    for (i = 0.0; i < maxIter; i++) {
        d = x * x + y * y;
        c = x * x - y * y;
        a = x * y;
        b = x * y;
        if (d > 4.0) break;
        x = 2.0 * x * c - a + 2.0 * y * a * b;
        y = 2.0 * y * d - b + 2.0 * x * a * b;
    }

    vec3 col = vec3(0.0);
    if (i < maxIter) {
        col = vec3(1.0 - (i / maxIter));
    } else {
        col = vec3(0.0);
    }

    fragColor = vec4(col, 1.0);
}