void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Seed values for Voronoi cells
    vec2 seed = vec2(
        sin(iTime * 0.1) * 0.5 + 0.5,
        cos(iTime * 0.2) * 0.5 + 0.5
    );

    // Calculate distance to nearest Voronoi cell
    float d = 0.0;
    for (int i = 0; i < 10; i++) {
        vec2 p = vec2(
            sin(iTime * 0.1 + float(i)) * 0.5 + 0.5,
            cos(iTime * 0.2 + float(i)) * 0.5 + 0.5
        );
        d = min(d, distance(uv, p));
    }

    // Color based on distance to nearest cell
    vec3 col = vec3(
        0.0,
        0.0,
        0.0
    );
    if (d < 0.01) {
        col = vec3(1.0, 0.0, 0.0);
    } else if (d < 0.02) {
        col = vec3(0.0, 1.0, 0.0);
    } else if (d < 0.03) {
        col = vec3(0.0, 0.0, 1.0);
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}