// Shadertoy evolving Julia set shader
// by Qwen

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Resolution and time
    vec2 iResolution = vec2(800.0, 600.0);
    float iTime = iTime * 0.5; // Adjust time speed

    // Normalize pixel coordinates to [-1, 1]
    vec2 uv = (fragCoord.xy / iResolution.xy) * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Julia set parameters
    vec2 c = vec2(-0.7, 0.28); // Julia set constant
    vec2 z = uv;
    float iterations = 0.0;

    // Evolving Julia set
    for (int i = 0; i < 100; i++) {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0) {
            break;
        }
        iterations += 1.0;
    }

    // Color mapping
    float t = fract(iterations / 100.0 + iTime * 0.5);
    vec3 color = vec3(t, t * 0.5, t * 0.3);
    color = pow(color, vec3(1.0 / 2.2)); // Gamma correction

    // Output color
    fragColor = vec4(color, 1.0);
}