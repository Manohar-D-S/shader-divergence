void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    float scale = 1.5;
    float maxIter = 256.0;

    vec2 z = (uv - center) * scale;
    float cReal = 0.285 + 0.01 * sin(iTime);
    float cImag = 0.01 * cos(iTime);

    float iter = 0.0;
    for (int i = 0; i < int(maxIter); i++) {
        float zReal = z.x;
        float zImag = z.y;
        float zReal2 = zReal * zReal;
        float zImag2 = zImag * zImag;
        float zReal3 = 3.0 * zReal2 - 1.0;
        float zImag3 = 3.0 * zImag2;

        if (zReal2 + zImag2 > 4.0) {
            break;
        }

        z.x = zReal3 + cReal;
        z.y = zImag3 + cImag;
        iter += 1.0;
    }

    float color = float(iter) / maxIter;
    fragColor = vec4(color, color, color, 1.0);
}