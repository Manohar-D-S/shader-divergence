void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and translate to zoom into the Mandelbrot set
    uv = uv * 3.0 - 1.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based zoom and pan
    uv.x += sin(iTime * 0.5) * 0.5;
    uv.y += cos(iTime * 0.5) * 0.5;

    // Mandelbrot parameters
    vec2 c = uv;
    vec2 z = vec2(0.0);
    int maxIterations = 100;
    int n = 0;

    // Mandelbrot iteration
    for (int i = 0; i < maxIterations; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0)
        {
            n = i;
            break;
        }
    }

    // Color mapping
    float brightness = float(n) / float(maxIterations);
    fragColor = vec4(vec3(brightness), 1.0);
}