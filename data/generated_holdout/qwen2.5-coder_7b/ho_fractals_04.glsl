void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and translate the coordinates for zooming
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    uv += vec2(0.0, sin(iTime) * 0.5); // Slowly zoom by moving the center

    // Mandelbrot parameters
    vec2 c = uv * 3.0 - 1.5;
    vec2 z = vec2(0.0);
    float iterations = 0.0;

    // Iterate to determine if the point belongs to the Mandelbrot set
    for (int i = 0; i < 256; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y + c.x, 2.0 * z.x * z.y + c.y);
        if (length(z) > 2.0)
        {
            break;
        }
        iterations = float(i);
    }

    // Color mapping
    float t = iterations / 256.0;
    vec3 color = vec3(0.0);
    color.r = sin(t * 10.0) * 0.5 + 0.5;
    color.g = sin(t * 12.0) * 0.5 + 0.5;
    color.b = sin(t * 14.0) * 0.5 + 0.5;

    // Output the color
    fragColor = vec4(color, 1.0);
}