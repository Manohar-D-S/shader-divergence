void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Get the resolution of the screen
    vec2 iResolution = vec2(800.0, 600.0); // Replace with actual iResolution if available

    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale the UV coordinates to fit the hex grid
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based animation
    float time = iTime * 0.5;

    // Create a grid of hexagons
    float hexSize = 0.1;
    float hexHeight = hexSize * sqrt(3.0);
    float hexWidth = hexSize * 2.0;
    float hexSpacing = hexHeight * 0.75;

    // Calculate the grid position
    vec2 gridPos = uv * hexSpacing;
    gridPos.x -= time * 0.1; // Horizontal movement
    gridPos.y -= time * 0.1; // Vertical movement

    // Calculate the hexagon's corners
    vec2 hexCorners[6];
    for (int i = 0; i < 6; i++) {
        float angle = radians(60.0 * i);
        hexCorners[i] = vec2(cos(angle), sin(angle)) * hexSize;
    }

    // Draw the hexagon
    vec4 color = vec4(0.0);
    for (int i = 0; i < 6; i++) {
        vec2 corner = hexCorners[i];
        vec2 nextCorner = hexCorners[(i + 1) % 6];
        vec2 dir = normalize(nextCorner - corner);
        vec2 perp = vec2(-dir.y, dir.x);
        vec2 toCorner = corner - gridPos;
        float dist = dot(toCorner, perp);
        if (dist < hexSize * 0.5) {
            color += vec4(1.0);
        }
    }

    // Apply a smooth step to the color
    color = smoothstep(0.0, 0.1, color);

    // Output the final color
    fragColor = color;
}