void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Hexagon grid parameters
    float hexSize = 0.1;
    float hexSpacing = 0.15;
    float hexAngle = radians(60.0);
    float hexRadius = hexSize * cos(hexAngle / 2.0);

    // Transform UV to hexagonal grid coordinates
    vec2 offset = vec2(0.5 * hexSize * cos(hexAngle), 0.5 * hexSize * sin(hexAngle));
    uv -= offset;
    uv.x += uv.y * tan(hexAngle / 2.0);
    uv /= hexSpacing;

    // Snap to nearest hexagon center
    uv = round(uv);

    // Calculate distance from hexagon center
    float dist = length(uv);
    float hexDist = hexRadius * sqrt(3.0);

    // Color based on hexagon distance
    if (dist <= hexDist) {
        col = vec3(0.0, 0.5, 1.0);
    } else {
        col = vec3(0.0);
    }

    // Animate the grid
    float animation = sin(iTime * 2.0) * 0.5 + 0.5;
    col *= animation;

    // Output to screen
    fragColor = vec4(col, 1.0);
}