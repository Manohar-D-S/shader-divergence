void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Map to [-1, 1] range

    // Parameters for the Julia set
    float c = 0.285; // Real part of the Julia constant
    float d = 0.010; // Imaginary part of the Julia constant
    float maxIter = 100.0; // Maximum number of iterations
    float escapeRadius = 2.0; // Escape radius

    // Initial point in the complex plane
    vec2 z = uv;

    // Time-based Julia constant
    float t = iTime * 0.1; // Adjust the speed of the Julia set evolution
    c += sin(t) * 0.1; // Vary the real part of the constant
    d += cos(t) * 0.1; // Vary the imaginary part of the constant

    // Iterate to determine the Julia set
    float iter = 0.0;
    for (float i = 0.0; i < maxIter; i++) {
        z = vec2(z.x * z.x - z.y * z.y + c, 2.0 * z.x * z.y + d);
        if (length(z) > escapeRadius) {
            iter = i;
            break;
        }
    }

    // Calculate the color based on the number of iterations
    float color = iter / maxIter;
    fragColor = vec4(vec3(color), 1.0);
}