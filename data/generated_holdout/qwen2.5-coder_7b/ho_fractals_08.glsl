void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and pan based on time
    float scale = 1.0 + sin(iTime * 0.5) * 0.5; // Slightly zoom in and out
    vec2 pan = vec2(cos(iTime * 0.3), sin(iTime * 0.3)) * 0.5; // Pan around

    // Map uv to the complex plane
    vec2 c = (uv - 0.5) * scale + pan;

    // Mandelbrot parameters
    vec2 z = vec2(0.0);
    int maxIterations = 100;
    float escapeRadius = 2.0;

    // Iterate to determine if the point belongs to the Mandelbrot set
    for (int i = 0; i < maxIterations; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > escapeRadius)
        {
            break;
        }
    }

    // Calculate the color based on the number of iterations
    float t = float(i) / float(maxIterations);
    vec3 color = vec3(0.0);
    if (i < maxIterations)
    {
        // Smooth color transition
        t = smoothstep(0.0, 1.0, t);
        color = vec3(0.5, 0.0, 0.5) * t + vec3(0.0, 0.5, 1.0) * (1.0 - t);
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}