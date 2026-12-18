void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 c = uv * 2.0 - 1.0; // Map to [-1, 1] range
    float t = iTime * 0.01; // Adjust time factor to control zoom speed

    float maxIter = 256.0;
    float iter = 0.0;
    float zr = 0.0;
    float zi = 0.0;

    for (int i = 0; i < maxIter; i++) {
        float zr2 = zr * zr;
        float zi2 = zi * zi;
        float zr4 = zr2 * zr2;
        float zi4 = zi2 * zi2;
        float zr6 = zr4 * zr2;
        float zi6 = zi4 * zi2;

        float temp = zr2 + zi2 - c.x;
        if (temp < 0.0) {
            break;
        }

        float temp2 = (zr * zi) * (zr * zi);
        if (temp2 < 0.0) {
            break;
        }

        zr = zr2 - zi2 + c.x;
        zi = 2.0 * (zr * zi) + c.y;
        iter = i + 1.0;
    }

    if (iter == maxIter) {
        iter = 0.0;
    }

    vec3 col = vec3(0.0);
    col.r = 0.5 + 0.5 * sin(iter * 0.1 + t);
    col.g = 0.5 + 0.5 * sin(iter * 0.2 + t);
    col.b = 0.5 + 0.5 * sin(iter * 0.3 + t);

    fragColor = vec4(col, 1.0);
}