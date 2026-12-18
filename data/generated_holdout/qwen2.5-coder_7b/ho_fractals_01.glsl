void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based Julia set parameters
    float juliaX = cos(iTime * 0.1) * 0.5;
    float juliaY = sin(iTime * 0.1) * 0.5;
    vec2 juliaC = vec2(juliaX, juliaY);

    // Julia set parameters
    vec2 z = uv;
    int maxIter = 100;
    float escapeRadius = 2.0;
    bool escaped = false;

    // Iterate to determine if the point belongs to the Julia set
    for (int i = 0; i < maxIter; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + juliaC;
        if (length(z) > escapeRadius)
        {
            escaped = true;
            break;
        }
    }

    // Color mapping
    float t = float(i) / float(maxIter);
    vec3 color = vec3(0.0);
    if (escaped)
    {
        color = vec3(t, 1.0 - t, 0.5);
    }
    else
    {
        color = vec3(0.0, 0.0, 0.0);
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}