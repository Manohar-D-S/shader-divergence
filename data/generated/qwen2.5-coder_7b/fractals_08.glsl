void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;

    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Time-based zoom and pan
    float zoom = 1.0 + sin(iTime) * 0.5; // Sine wave for zooming in and out
    float panX = sin(iTime * 0.5) * 0.5; // Sine wave for panning horizontally
    float panY = cos(iTime * 0.5) * 0.5; // Cosine wave for panning vertically
    uv = uv * zoom + vec2(panX, panY);

    // Mandelbrot parameters
    vec2 c = uv;
    vec2 z = vec2(0.0);
    int maxIterations = 100;
    float escapeRadius = 2.0;

    // Mandelbrot iteration
    for (int i = 0; i < maxIterations; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > escapeRadius)
        {
            break;
        }
    }

    // Color mapping
    float brightness = float(i) / maxIterations;
    fragColor = vec4(vec3(brightness), 1.0);
}