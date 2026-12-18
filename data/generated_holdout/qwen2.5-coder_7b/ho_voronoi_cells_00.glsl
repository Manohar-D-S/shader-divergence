void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based animation
    float time = iTime * 0.5;
    
    // Scale factor for the Voronoi cells
    float scale = 10.0;
    
    // Distance to the nearest cell center
    float minDist = 1.0;
    
    // Number of cells
    int numCells = 100;
    
    // Generate random cell centers
    for (int i = 0; i < numCells; i++)
    {
        vec2 cellCenter = fract(uv * scale + vec2(float(i) / numCells, time));
        float dist = length(cellCenter - uv);
        minDist = min(minDist, dist);
    }
    
    // Color based on the distance to the nearest cell center
    vec3 color = vec3(1.0) - smoothstep(0.0, 0.1, minDist);
    
    // Slightly rotate the color to create a more dynamic effect
    float angle = time * 0.5;
    color = vec3(cos(angle) * color.r + sin(angle) * color.g,
                 -sin(angle) * color.r + cos(angle) * color.g,
                 color.b);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}