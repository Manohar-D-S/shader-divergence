void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Cellular noise
    vec2 p = floor(uv * res) + vec2(.5);
    float n = 0.0;
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            vec2 q = p + vec2(i, j);
            n += sin(q.x * 10.0 + q.y * 20.0 + t) * 0.5;
        }
    }

    // Glow effect
    float glow = 0.0;
    for (int i = -2; i <= 2; i++) {
        for (int j = -2; j <= 2; j++) {
            vec2 q = p + vec2(i, j);
            glow += sin(q.x * 10.0 + q.y * 20.0 + t) * 0.1;
        }
    }

    // Combine noise and glow
    n += glow * 0.5;

    // Output
    fragColor = vec4(vec3(n), 1.0);
}