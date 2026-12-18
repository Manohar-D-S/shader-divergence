void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for Voronoi pattern
    float t = iTime * 0.1;

    // Seed values for Voronoi cells
    vec2 seed1 = vec2(sin(t), cos(t));
    vec2 seed2 = vec2(cos(t), sin(t));

    // Calculate Voronoi distance
    float d = 0.0;
    for (int i = 0; i < 10; i++) {
        vec2 p = vec2(sin(i * 0.1 + t), cos(i * 0.1 + t));
        d += distance(uv, p + seed1) + distance(uv, p + seed2);
    }

    // Color based on distance
    vec3 col = vec3(0.0);
    if (d < 0.5) {
        col = vec3(1.0, 0.0, 0.0); // Red
    } else if (d < 1.0) {
        col = vec3(0.0, 1.0, 0.0); // Green
    } else {
        col = vec3(0.0, 0.0, 1.0); // Blue
    }

    // Output color
    fragColor = vec4(col, 1.0);
}