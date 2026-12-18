void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and translate UV coordinates to zoom and pan
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio
    uv += vec2(0.0, iTime * 0.1); // Pan effect
    uv *= 1.0 + sin(iTime * 0.5) * 0.2; // Zoom effect
    
    // Mandelbrot parameters
    vec2 c = uv * 2.0 - 1.0;
    vec2 z = vec2(0.0);
    int maxIter = 100;
    float zoom = 1.0;
    
    // Mandelbrot iteration
    for (int i = 0; i < maxIter; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0)
        {
            break;
        }
    }
    
    // Color mapping
    float brightness = float(maxIter - i) / float(maxIter);
    vec3 color = vec3(brightness, brightness * 0.5, brightness * 0.2);
    
    // Output the color
    fragColor = vec4(color, 1.0);
}