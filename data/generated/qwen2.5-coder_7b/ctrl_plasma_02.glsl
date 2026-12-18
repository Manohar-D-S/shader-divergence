void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based parameters
    float t = iTime * 0.5;

    // Color palette
    vec3 colors[8];
    colors[0] = vec3(1.0, 0.0, 0.0); // Red
    colors[1] = vec3(1.0, 0.5, 0.0); // Orange
    colors[2] = vec3(1.0, 1.0, 0.0); // Yellow
    colors[3] = vec3(0.0, 1.0, 0.0); // Green
    colors[4] = vec3(0.0, 0.0, 1.0); // Blue
    colors[5] = vec3(0.5, 0.0, 1.0); // Indigo
    colors[6] = vec3(1.0, 0.0, 1.0); // Violet
    colors[7] = vec3(0.5, 0.5, 0.5); // Gray

    // Distance field
    float d = length(uv);
    float angle = atan(uv.y, uv.x);
    float phase = sin(angle * 10.0 + t) * 0.5 + 0.5;

    // Interpolate between colors
    vec3 color = vec3(0.0);
    for (int i = 0; i < 8; i++) {
        float dist = abs(phase - float(i) / 8.0);
        if (dist < 0.1) {
            color += colors[i] * (1.0 - dist * 10.0);
        }
    }

    // Sine wave effect
    color *= sin(d * 10.0 + t) * 0.5 + 0.5;

    // Output color
    fragColor = vec4(color, 1.0);
}