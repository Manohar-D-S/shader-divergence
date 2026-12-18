void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based zoom and pan
    float zoom = 1.0 + sin(iTime) * 0.5;
    float panX = cos(iTime) * 0.5;
    float panY = sin(iTime) * 0.5;
    uv = uv * zoom + vec2(panX, panY);

    // Burning Ship fractal parameters
    vec2 c = uv;
    vec2 z = vec2(0.0);
    float iterations = 0.0;
    float maxIterations = 100.0;

    // Burning Ship fractal algorithm
    for (float i = 0.0; i < maxIterations; i++)
    {
        z = vec2(abs(z.x * z.x) - abs(z.y * z.y), 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0)
        {
            iterations = i;
            break;
        }
    }

    // Color mapping
    float brightness = iterations / maxIterations;
    vec3 color = vec3(brightness, brightness * 0.5, brightness * 0.25);

    // Output the color
    fragColor = vec4(color, 1.0);
}