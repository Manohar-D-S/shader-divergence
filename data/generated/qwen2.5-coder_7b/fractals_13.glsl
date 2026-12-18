void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and translate uv to the range [-2, 2]
    uv = uv * 4.0 - 2.0;

    // Time-based parameter for the Julia set
    float t = iTime * 0.5;

    // Julia set parameter c
    vec2 c = vec2(cos(t), sin(t));

    // Initial point z
    vec2 z = uv;

    // Maximum number of iterations
    int maxIter = 128;

    // Iterate to determine if the point belongs to the Julia set
    for (int i = 0; i < maxIter; i++)
    {
        // Mandelbrot-like iteration
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;

        // Check if the point has escaped the circle of radius 2
        if (length(z) > 2.0)
        {
            break;
        }
    }

    // Calculate the color based on the number of iterations
    float brightness = float(maxIter - i) / float(maxIter);
    vec3 color = vec3(brightness, brightness * 0.5, brightness * 0.25);

    // Output the final color
    fragColor = vec4(color, 1.0);
}