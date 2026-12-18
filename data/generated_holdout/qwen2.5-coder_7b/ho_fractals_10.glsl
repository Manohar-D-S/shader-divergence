void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Initial values for the fractal
    vec2 z = vec2(0.0);
    vec2 c = uv;
    float iterations = 0.0;
    float maxIterations = 100.0;

    // Burning Ship fractal algorithm
    for (float i = 0.0; i < maxIterations; i++) {
        z = vec2(abs(z.x * z.x - z.y * z.y), 2.0 * abs(z.x * z.y)) + c;
        if (length(z) > 2.0) {
            iterations = i;
            break;
        }
    }

    // Calculate the color based on the number of iterations
    float brightness = 1.0 - iterations / maxIterations;
    fragColor = vec4(vec3(brightness), 1.0);
}