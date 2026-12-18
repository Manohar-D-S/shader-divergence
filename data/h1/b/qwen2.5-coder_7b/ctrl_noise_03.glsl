void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]

    // Time-based domain warping
    float t = iTime * 0.5;
    uv.x += sin(uv.y * 10.0 + t) * 0.1;
    uv.y += cos(uv.x * 10.0 + t) * 0.1;

    // Marble-like noise
    float noise = 0.0;
    float scale = 10.0;
    float frequency = 1.0;
    float amplitude = 1.0;

    for (int i = 0; i < 8; i++) {
        noise += amplitude * fract(sin(mod(dot(uv * frequency, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
        frequency *= 2.0;
        amplitude *= 0.5;
    }

    // Normalize noise
    noise = (noise - 0.5) * 2.0;

    // Color mapping
    vec3 color = vec3(noise * 0.5 + 0.5);
    color = pow(color, vec3(1.0 / 2.2)); // Gamma correction

    fragColor = vec4(color, 1.0);
}