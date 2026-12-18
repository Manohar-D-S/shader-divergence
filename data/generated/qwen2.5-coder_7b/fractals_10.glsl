void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to -1 to 1

    // Initial values for the Burning Ship fractal
    vec2 z = vec2(0.0, 0.0);
    vec2 c = uv * 2.0 - 1.0; // Scale to -1 to 1
    float iterations = 0.0;
    float maxIterations = 100.0;

    // Burning Ship fractal algorithm
    for (iterations = 0.0; iterations < maxIterations; iterations++) {
        z = vec2(abs(z.x * z.x) - abs(z.y * z.y), 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0) {
            break;
        }
    }

    // Color mapping
    float brightness = 1.0 - (iterations / maxIterations);
    vec3 color = vec3(brightness, brightness * 0.5, brightness * 0.25);

    // Output the final color
    fragColor = vec4(color, 1.0);
}