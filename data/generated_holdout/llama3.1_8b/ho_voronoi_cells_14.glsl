void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based seed for Voronoi pattern
    float seed = iTime * 0.1;

    // Calculate Voronoi cell coordinates
    vec2 cellPos = floor(uv * 10.0) + seed;

    // Calculate distance to nearest Voronoi cell
    float dist = length(uv - cellPos);

    // Calculate color based on distance and cell position
    vec3 col = vec3(
        sin(cellPos.x * 0.1 + iTime * 0.1) * 0.5 + 0.5,
        sin(cellPos.y * 0.1 + iTime * 0.1) * 0.5 + 0.5,
        sin(cellPos.x * 0.1 + cellPos.y * 0.1 + iTime * 0.1) * 0.5 + 0.5
    );

    // Apply distance-based gradient to color
    col = mix(col, vec3(0.0), smoothstep(0.0, 0.1, dist));

    // Output final color
    fragColor = vec4(col, 1.0);
}