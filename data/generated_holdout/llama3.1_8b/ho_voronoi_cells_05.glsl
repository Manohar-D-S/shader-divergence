void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Cellular noise parameters
    float scale = 10.0;
    float offset = 0.5;

    // Calculate the cellular noise value
    float noise = 0.0;
    for (int x = -1; x <= 1; x++)
    {
        for (int y = -1; y <= 1; y++)
        {
            vec2 p = floor(uv + vec2(x, y) * scale) + vec2(offset, offset);
            noise += sin(p.x + p.y * 12.0) * 0.5;
        }
    }

    // Apply a glow effect to the noise value
    float glow = smoothstep(0.0, 0.1, abs(noise - 0.5));
    noise = noise + glow * 0.5;

    // Output the final color
    fragColor = vec4(vec3(noise), 1.0);
}