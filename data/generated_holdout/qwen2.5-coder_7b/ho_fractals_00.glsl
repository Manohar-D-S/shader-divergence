void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Map to [-1, 1]
    
    // Zoom and pan based on time
    float zoom = 1.0 + sin(iTime * 0.5) * 0.5; // Slowly zoom in and out
    float panX = sin(iTime * 0.3) * 0.2; // Slowly pan horizontally
    float panY = cos(iTime * 0.3) * 0.2; // Slowly pan vertically
    uv.x *= zoom;
    uv.y *= zoom;
    uv.x += panX;
    uv.y += panY;
    
    // Mandelbrot parameters
    vec2 c = uv;
    vec2 z = vec2(0.0, 0.0);
    int maxIterations = 100;
    float escapeRadius = 2.0;
    float iteration = 0.0;
    
    // Mandelbrot iteration
    for (int i = 0; i < maxIterations; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y + c.x, 2.0 * z.x * z.y + c.y);
        if (length(z) > escapeRadius)
        {
            iteration = float(i);
            break;
        }
    }
    
    // Color mapping
    float t = iteration / float(maxIterations);
    vec3 color = vec3(0.0);
    color.r = smoothstep(0.0, 0.3, t);
    color.g = smoothstep(0.3, 0.6, t);
    color.b = smoothstep(0.6, 1.0, t);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}