void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Layer 1: Simple noise
    float n1 = sin((uv.x + t) * 12.0) * 0.5 + 0.5;

    // Layer 2: Softened noise
    float n2 = smoothstep(0.1, 0.9, sin((uv.x + t) * 24.0)) * 0.5 + 0.5;

    // Layer 3: Softened noise with offset
    float n3 = smoothstep(0.1, 0.9, sin((uv.x + t + 0.1) * 24.0)) * 0.5 + 0.5;

    // Combine layers
    float noise = n1 + n2 + n3;

    // Soften noise
    noise = smoothstep(0.0, 1.0, noise);

    // Color
    vec3 col = vec3(noise);

    // Output
    fragColor = vec4(col, 1.0);
}