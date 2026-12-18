void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Cellular noise pattern
    float noise = 0.0;
    for (int i = -3; i <= 3; i++)
        for (int j = -3; j <= 3; j++)
            noise += sin((uv.x + i * 0.1) * 12.0) * sin((uv.y + j * 0.1) * 12.0);
    noise = (noise + 1.0) / 8.0;

    // Glowing edges
    float glow = 0.0;
    for (int i = -1; i <= 1; i++)
        for (int j = -1; j <= 1; j++)
            glow += (noise + i * 0.1 + j * 0.1) * 0.1;

    // Combine noise and glow
    vec3 col = vec3(noise, noise, noise) + vec3(glow, glow, glow) * 0.5;

    // Output to screen
    fragColor = vec4(col, 1.0);
}