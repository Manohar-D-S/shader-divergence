void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and translate the coordinates to fit the Julia set
    uv = uv * 4.0 - 2.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based Julia set parameters
    float time = iTime * 0.5;
    vec2 c = vec2(cos(time), sin(time));

    // Julia set parameters
    vec2 z = uv;
    int maxIter = 128;
    bool escaped = false;

    // Iterate to compute the Julia set
    for (int i = 0; i < maxIter; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0)
        {
            escaped = true;
            break;
        }
    }

    // Color mapping
    float brightness = 1.0 - float(escaped) * float(i) / float(maxIter);
    vec3 color = vec3(brightness) * vec3(1.0, 0.5, 0.25);

    // Output the final color
    fragColor = vec4(color, 1.0);
}