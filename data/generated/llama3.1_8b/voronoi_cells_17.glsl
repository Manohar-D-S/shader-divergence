// Cellular noise with glowing edges

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Cellular noise function
    float noise = 0.0;
    for (int i = -4; i <= 4; i++)
    for (int j = -4; j <= 4; j++)
    {
        vec2 p = uv + vec2(i, j) + vec2(sin(t + i * 0.1), cos(t + j * 0.1));
        noise += sin(p.x * 12.9898 + p.y * 4.1414) * 0.5;
    }

    // Glow effect
    float glow = 0.0;
    for (int i = -2; i <= 2; i++)
    for (int j = -2; j <= 2; j++)
    {
        vec2 p = uv + vec2(i, j) + vec2(sin(t + i * 0.1), cos(t + j * 0.1));
        glow += sin(p.x * 12.9898 + p.y * 4.1414) * 0.1;
    }

    // Combine noise and glow
    noise += glow * 0.5;

    // Color the noise
    vec3 col = vec3(noise);
    col = mix(vec3(0.0), col, 0.5 + 0.5 * sin(t));

    // Output the final color
    fragColor = vec4(col, 1.0);
}