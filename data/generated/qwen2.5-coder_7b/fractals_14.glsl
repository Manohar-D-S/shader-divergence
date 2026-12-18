void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based parameters
    float time = iTime * 0.5;

    // Burning Ship fractal parameters
    vec2 c = uv;
    vec2 z = vec2(0.0);
    float iterations = 0.0;
    float maxIterations = 100.0;

    // Burning Ship fractal algorithm
    for (float i = 0.0; i < maxIterations; i++)
    {
        z.x = abs(z.x) * z.x - z.y * z.y + c.x;
        z.y = 2.0 * abs(z.x) * z.y + c.y;
        iterations = i;

        if (length(z) > 2.0)
        {
            break;
        }
    }

    // Color mapping
    float brightness = iterations / maxIterations;
    vec3 color = vec3(brightness, brightness * 0.5, brightness * 0.25);

    // Animation effect
    color *= sin(time + uv.x * 10.0) * 0.5 + 0.5;

    // Output the final color
    fragColor = vec4(color, 1.0);
}