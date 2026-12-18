void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Layer 1: Simple noise
    float noise1 = sin((uv.x + time) * 12.0) * 0.5 + 0.5;

    // Layer 2: Softened noise
    float noise2 = smoothstep(0.0, 0.1, abs((uv.x + time) * 6.0 - 0.5)) * 0.5 + 0.5;

    // Layer 3: Cloud-like noise
    float noise3 = smoothstep(0.0, 0.2, abs((uv.x + time) * 3.0 - 0.5)) * 0.5 + 0.5;

    // Combine layers
    float noise = (noise1 + noise2 + noise3) / 3.0;

    // Color
    vec3 col = vec3(noise);

    // Output
    fragColor = vec4(col, 1.0);
}