uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;

    // Seed points
    vec2 seed1 = vec2(sin(iTime), cos(iTime));
    vec2 seed2 = vec2(cos(iTime), sin(iTime));
    vec2 seed3 = vec2(sin(iTime * 1.1), cos(iTime * 1.1));
    vec2 seed4 = vec2(cos(iTime * 1.1), sin(iTime * 1.1));

    // Calculate distances to seed points
    float dist1 = length(uv - seed1);
    float dist2 = length(uv - seed2);
    float dist3 = length(uv - seed3);
    float dist4 = length(uv - seed4);

    // Calculate Voronoi cell
    float cell = min(min(dist1, dist2), min(dist3, dist4));

    // Color based on distance to seed points
    vec3 col = vec3(
        (dist1 < dist2) ? 1.0 : 0.0,
        (dist2 < dist1) ? 1.0 : 0.0,
        (dist3 < dist4) ? 1.0 : 0.0
    );

    // Add some noise to the color
    col += 0.1 * sin(cell * 10.0 + iTime);

    // Output color
    fragColor = vec4(col, 1.0);
}