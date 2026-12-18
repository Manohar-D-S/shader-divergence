void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Cellular noise frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Cellular noise function
    float noise = 0.0;
    for (int i = -2; i <= 2; i++)
        for (int j = -2; j <= 2; j++)
            noise += sin((uv.x + i * t + j * 0.1) * freq) * sin((uv.y + i * 0.1 + j * t) * freq);

    // Glow effect
    float glow = 0.0;
    for (int i = -2; i <= 2; i++)
        for (int j = -2; j <= 2; j++)
            glow += sin((uv.x + i * t + j * 0.1) * freq) * sin((uv.y + i * 0.1 + j * t) * freq) * 0.1;

    // Combine noise and glow
    float col = (noise + glow) * 0.5 + 0.5;

    // Output color
    fragColor = vec4(col, col, col, 1.0);
}