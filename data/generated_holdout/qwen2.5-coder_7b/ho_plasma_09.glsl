void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float time = iTime * 0.5;

    // Color palette
    vec3 colors[3];
    colors[0] = vec3(1.0, 0.0, 0.0); // Red
    colors[1] = vec3(0.0, 1.0, 0.0); // Green
    colors[2] = vec3(0.0, 0.0, 1.0); // Blue

    // Interference pattern
    float interference = 0.0;
    for (int i = 0; i < 3; i++) {
        float freq = 10.0 + float(i) * 5.0;
        interference += sin(uv.x * freq + time) * sin(uv.y * freq + time) * colors[i];
    }

    // Final color
    fragColor = vec4(interference, interference, interference, 1.0);
}