void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed points for Voronoi diagram
    vec2 p = vec2(
        sin(iTime * 0.1) * 0.5 + 0.25,
        cos(iTime * 0.2) * 0.5 + 0.25
    );

    // Calculate distance to nearest seed point
    float d = length(uv - p);

    // Color based on distance to nearest seed point
    vec3 col = vec3(
        smoothstep(0.0, 0.1, d),
        smoothstep(0.0, 0.1, d + 0.1),
        smoothstep(0.0, 0.1, d + 0.2)
    );

    // Add some noise to the color
    col += 0.1 * sin((uv + p) * 10.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}