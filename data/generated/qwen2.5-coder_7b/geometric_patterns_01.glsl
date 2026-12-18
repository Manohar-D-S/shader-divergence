void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float time = iTime * 0.5;

    // Hexagon grid parameters
    float hexSize = 0.1;
    float hexHeight = hexSize * sqrt(3.0);
    float hexWidth = hexSize * 2.0;
    float hexSpacing = hexHeight * 1.5;

    // Calculate grid position
    vec2 gridPos = uv * hexSpacing - vec2(hexWidth * 0.5, hexHeight * 0.75);

    // Calculate hexagon vertices
    vec2 hexVertices[6];
    for (int i = 0; i < 6; i++) {
        float angle = radians(60.0 * i);
        hexVertices[i] = vec2(cos(angle), sin(angle)) * hexSize;
    }

    // Calculate distance to hexagon center
    vec2 center = vec2(0.0, hexHeight * 0.25);
    vec2 closestPoint = gridPos - center;
    closestPoint.x -= hexWidth * 0.5 * floor((gridPos.x + hexWidth * 0.5) / hexWidth);
    closestPoint.y -= hexHeight * 0.75 * floor((gridPos.y + hexHeight * 0.75) / hexHeight);

    // Calculate distance to hexagon
    float dist = length(closestPoint) - hexSize;

    // Color based on distance
    vec3 color = vec3(0.0);
    if (dist < 0.0) {
        color = vec3(1.0, 0.0, 0.0); // Inside hexagon
    } else if (dist < hexSize) {
        color = vec3(1.0, 1.0, 0.0); // Near hexagon
    } else {
        color = vec3(0.0, 0.0, 1.0); // Outside hexagon
    }

    // Apply time-based animation
    color = mix(color, vec3(0.0), sin(time + gridPos.x * 10.0 + gridPos.y * 10.0) * 0.5 + 0.5);

    // Output final color
    fragColor = vec4(color, 1.0);
}