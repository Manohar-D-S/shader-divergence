void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Julia set parameters
    vec2 c = vec2(-0.7, 0.28); // You can change this to animate different Julia sets
    vec2 z = uv;
    int maxIter = 100;
    float escapeRadius = 2.0;

    // Animation parameter
    float t = iTime * 0.1; // Adjust the speed of the animation

    // Julia set calculation
    for (int i = 0; i < maxIter; i++) {
        z = vec2(z.x * z.x - z.y * z.y + c.x + t, 2.0 * z.x * z.y + c.y);
        if (length(z) > escapeRadius) {
            break;
        }
    }

    // Color mapping
    float n = float(i);
    float brightness = 1.0 - n / float(maxIter);
    fragColor = vec4(vec3(brightness), 1.0);
}