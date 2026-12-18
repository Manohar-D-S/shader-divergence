void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for cellular noise
    float t = iTime * 0.1;

    // Cellular noise function
    float noise = 0.0;
    for (int x = -2; x <= 2; x++)
    for (int y = -2; y <= 2; y++)
    {
        vec2 p = uv + vec2(x, y) + vec2(sin(t + x * 0.1), cos(t + y * 0.1));
        noise += sin(p.x * 3.14159 + p.y * 3.14159) * 0.1;
    }

    // Glow effect
    float glow = 0.0;
    for (int x = -2; x <= 2; x++)
    for (int y = -2; y <= 2; y++)
    {
        vec2 p = uv + vec2(x, y) + vec2(sin(t + x * 0.1), cos(t + y * 0.1));
        glow += sin(p.x * 3.14159 + p.y * 3.14159) * 0.01;
    }

    // Combine noise and glow
    float col = noise + glow;

    // Output color
    fragColor = vec4(vec3(col), 1.0);
}