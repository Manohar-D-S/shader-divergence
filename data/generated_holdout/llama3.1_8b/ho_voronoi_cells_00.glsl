void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = uv * 10.0;

    // Seed points
    vec2 seed1 = vec2(sin(iTime), cos(iTime));
    vec2 seed2 = vec2(cos(iTime), sin(iTime));
    vec2 seed3 = vec2(sin(iTime + 0.5), cos(iTime + 0.5));
    vec2 seed4 = vec2(cos(iTime + 0.5), sin(iTime + 0.5));

    // Distance to seed points
    float d1 = distance(p, seed1);
    float d2 = distance(p, seed2);
    float d3 = distance(p, seed3);
    float d4 = distance(p, seed4);

    // Voronoi cell
    float c = min(min(d1, d2), min(d3, d4));

    // Color
    vec3 col = vec3(0.0);
    if (c < 0.5) {
        col = vec3(1.0, 0.0, 0.0);
    } else if (c < 1.0) {
        col = vec3(0.0, 1.0, 0.0);
    } else {
        col = vec3(0.0, 0.0, 1.0);
    }

    // Add some noise to the color
    col += 0.1 * sin((p.x + iTime) * 10.0) * vec3(0.5, 0.5, 0.5);

    fragColor = vec4(col, 1.0);
}