void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Time-based Julia set parameters
    float time = iTime * 0.1; // Adjust speed of evolution
    vec2 c = vec2(cos(time), sin(time)); // Rotating Julia set

    // Julia set parameters
    vec2 z = uv;
    int maxIterations = 100;
    bool escaped = false;

    for (int i = 0; i < maxIterations; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0)
        {
            escaped = true;
            break;
        }
    }

    // Color mapping
    float brightness = 1.0 - float(escaped) * float(i) / float(maxIterations);
    vec3 color = vec3(brightness, brightness * 0.5, brightness * 0.25);

    // Output the color
    fragColor = vec4(color, 1.0);
}