void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and translate the coordinates to zoom and pan
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    uv += vec2(0.5 * sin(iTime), 0.5 * cos(iTime));

    // Mandelbrot parameters
    vec2 c = uv * 3.0 - vec2(1.5, 1.0);
    vec2 z = vec2(0.0);
    int maxIter = 100;
    int iter = 0;

    // Mandelbrot iteration
    for (int i = 0; i < maxIter; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0)
        {
            iter = i;
            break;
        }
    }

    // Color mapping
    float t = float(iter) / float(maxIter);
    vec3 col = vec3(0.0);
    col.r = smoothstep(0.0, 0.3, t);
    col.g = smoothstep(0.3, 0.6, t);
    col.b = smoothstep(0.6, 1.0, t);

    // Output the color
    fragColor = vec4(col, 1.0);
}