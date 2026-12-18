void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Hexagonal grid parameters
    float hexSize = 0.1;
    float hexHeight = hexSize * sqrt(3.0);
    float hexWidth = hexSize * 2.0;
    float hexSpacing = hexHeight * 1.5;

    // Calculate the grid position
    vec2 gridPos = uv / hexSpacing;
    gridPos.x += gridPos.y * 0.5;
    gridPos *= hexWidth;

    // Calculate the distance from the center of the hexagon
    float dist = length(gridPos);

    // Calculate the angle of the hexagon
    float angle = atan(gridPos.y, gridPos.x);

    // Animate the hexagon
    float animation = sin(angle * 6.0 + time) * 0.1;

    // Draw the hexagon
    vec3 color = vec3(0.0);
    if (dist < hexSize + animation) {
        color = vec3(1.0);
    }

    // Output the color
    fragColor = vec4(color, 1.0);
}