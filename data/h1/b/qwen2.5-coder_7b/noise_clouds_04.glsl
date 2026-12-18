// Shadertoy-style GLSL shader for fractal noise clouds

// Fractal noise function
float fractalNoise(vec2 p, float scale) {
    float total = 0.0;
    float frequency = 1.0;
    float amplitude = 1.0;
    float persistence = 0.5;
    float lacunarity = 2.0;
    float noise;

    for (int i = 0; i < 8; i++) {
        noise = fract(sin(mod(dot(p * frequency, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
        total += noise * amplitude;
        frequency *= lacunarity;
        amplitude *= persistence;
    }

    return total;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y-axis

    // Time-based offset to create drifting effect
    float timeOffset = iTime * 0.5;

    // Scale and offset the UV coordinates to create the fractal noise pattern
    vec2 noiseUV = uv * 10.0 + timeOffset;

    // Generate fractal noise
    float noise = fractalNoise(noiseUV, 1.0);

    // Map the noise value to a color
    vec3 color = vec3(noise * 0.5 + 0.5);

    // Add a gradient effect to simulate sky
    float skyGradient = uv.y * 0.5 + 0.5;
    color = mix(vec3(0.5, 0.8, 1.0), color, skyGradient);

    // Set the fragment color
    fragColor = vec4(color, 1.0);
}