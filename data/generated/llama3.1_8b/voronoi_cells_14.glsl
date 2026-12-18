void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Seed values for Voronoi cells
    vec2 seed1 = vec2(sin(t), cos(t)) * 10.0;
    vec2 seed2 = vec2(cos(t), sin(t)) * 10.0;

    // Calculate Voronoi cell distance
    float d = 0.0;
    for (int i = 0; i < 10; i++) {
        vec2 p = vec2(sin(t + float(i)), cos(t + float(i))) * 10.0;
        d = min(d, distance(uv, p));
    }

    // Calculate color based on distance
    vec3 col = vec3(0.0);
    if (d < 0.1) {
        col = vec3(0.5, 0.5, 0.5); // Center cell
    } else if (d < 0.2) {
        col = vec3(0.2, 0.2, 0.2); // First ring
    } else if (d < 0.3) {
        col = vec3(0.1, 0.1, 0.1); // Second ring
    } else {
        col = vec3(0.0, 0.0, 0.0); // Outer cells
    }

    // Add some noise to the color
    col += 0.1 * sin(uv.x * 10.0 + t) * sin(uv.y * 10.0 + t);

    // Output the final color
    fragColor = vec4(col, 1.0);
}