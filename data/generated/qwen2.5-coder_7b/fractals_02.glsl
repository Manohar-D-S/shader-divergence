void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    
    // Time-based zoom and pan
    float zoom = 1.0 + sin(iTime * 0.5) * 0.5;
    uv *= zoom;
    uv += vec2(0.0, sin(iTime * 0.3) * 0.2);
    
    // Burning Ship fractal parameters
    vec2 z = vec2(0.0);
    vec2 c = uv;
    float iterations = 0.0;
    float maxIterations = 100.0;
    
    // Burning Ship fractal algorithm
    for (float i = 0.0; i < maxIterations; i++)
    {
        z = vec2(abs(z.x * z.x) - abs(z.y * z.y), 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0)
        {
            iterations = i;
            break;
        }
    }
    
    // Color mapping
    float t = iterations / maxIterations;
    vec3 color = vec3(0.0);
    if (t < 0.33)
    {
        color = vec3(1.0, 0.0, 0.0); // Red
    }
    else if (t < 0.66)
    {
        color = vec3(0.0, 1.0, 0.0); // Green
    }
    else
    {
        color = vec3(0.0, 0.0, 1.0); // Blue
    }
    
    // Output the color
    fragColor = vec4(color, 1.0);
}