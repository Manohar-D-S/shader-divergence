void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Get the aspect ratio of the screen
    vec2 iResolution = vec2(1280.0, 720.0);
    float aspect = iResolution.x / iResolution.y;

    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and center the coordinates
    uv.x = uv.x * aspect - 1.0;
    uv.y = uv.y * 2.0 - 1.0;

    // Time-based Julia set constant
    float time = iTime * 0.5;
    vec2 c = vec2(cos(time), sin(time)) * 0.5 + vec2(-0.7, 0.27015);

    // Julia set parameters
    vec2 z = uv;
    int maxIter = 100;
    float escapeRadius = 2.0;

    // Iterate to compute the Julia set
    for (int i = 0; i < maxIter; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > escapeRadius)
        {
            break;
        }
    }

    // Compute the color based on the number of iterations
    float brightness = float(maxIter - i) / float(maxIter);
    vec3 color = vec3(brightness * 0.5, brightness * 0.3, brightness * 0.8);

    // Output the final color
    fragColor = vec4(color, 1.0);
}