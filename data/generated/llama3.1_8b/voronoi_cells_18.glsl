void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Voronoi cell size and offset
    float cellSize = 0.1 + sin(t) * 0.05;
    vec2 cellOffset = vec2(sin(t), cos(t)) * 0.5;

    // Generate Voronoi points
    vec2 p = floor(uv * 10.0) + cellOffset;
    vec2 center = p;

    // Calculate distance to nearest point
    float dist = 1000.0;
    for (int i = -1; i <= 1; i++)
    {
        for (int j = -1; j <= 1; j++)
        {
            vec2 point = p + vec2(i, j);
            float d = length(point - center);
            dist = min(dist, d);
        }
    }

    // Color based on distance
    vec3 col = vec3(0.0);
    if (dist < cellSize)
    {
        col = vec3(1.0, 0.0, 0.0); // Red for close points
    }
    else
    {
        col = vec3(0.0, 1.0, 0.0); // Green for far points
    }

    // Add some noise to the color
    col += sin((center + t) * 10.0) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}