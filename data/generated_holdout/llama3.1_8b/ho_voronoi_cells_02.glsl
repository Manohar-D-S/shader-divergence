void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed points for Voronoi cells
    vec2 seed = vec2(
        sin(iTime + uv.x * 10.0),
        cos(iTime + uv.y * 10.0)
    );

    // Calculate distance to seed points
    float d = length(uv - seed);

    // Color based on distance to seed points
    vec3 col = vec3(
        sin(d * 10.0 + iTime),
        cos(d * 10.0 + iTime),
        sin(d * 10.0 + iTime)
    );

    // Add some noise to the color
    col += sin(seed.x * 10.0 + iTime) * 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}