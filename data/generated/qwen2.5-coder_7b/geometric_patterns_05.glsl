void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale the UV coordinates to make the grid larger
    uv *= 2.0;
    
    // Rotate the UV coordinates to create a hexagonal grid
    float angle = radians(30.0);
    uv = mat2(cos(angle), -sin(angle), sin(angle), cos(angle)) * uv;
    
    // Calculate the grid cell size
    float cellSize = 0.1;
    
    // Calculate the grid cell index
    vec2 cellIndex = floor(uv / cellSize);
    
    // Calculate the cell center
    vec2 cellCenter = cellIndex * cellSize + cellSize * 0.5;
    
    // Calculate the distance from the cell center
    vec2 dist = uv - cellCenter;
    
    // Calculate the distance to the nearest hexagon edge
    float distToEdge = length(dist) - cellSize * 0.5;
    
    // Calculate the distance to the nearest hexagon center
    float distToCenter = length(dist);
    
    // Calculate the color based on the distance to the nearest hexagon center
    vec3 color = vec3(0.0);
    if (distToCenter < cellSize * 0.5) {
        color = vec3(1.0, 0.0, 0.0); // Red for the center of the hexagon
    } else if (distToEdge < 0.0) {
        color = vec3(0.0, 1.0, 0.0); // Green for the edges of the hexagon
    } else {
        color = vec3(0.0, 0.0, 1.0); // Blue for the background
    }
    
    // Animate the grid by rotating the cells
    float animation = sin(iTime * 2.0) * 0.5 + 0.5;
    cellIndex.x += animation * 0.5;
    cellIndex.y += animation * 0.5;
    
    // Apply the animation to the cell center
    cellCenter = cellIndex * cellSize + cellSize * 0.5;
    
    // Calculate the final distance to the nearest hexagon center
    distToCenter = length(uv - cellCenter);
    
    // Calculate the final color based on the distance to the nearest hexagon center
    if (distToCenter < cellSize * 0.5) {
        color = vec3(1.0, 0.0, 0.0); // Red for the center of the hexagon
    } else if (distToEdge < 0.0) {
        color = vec3(0.0, 1.0, 0.0); // Green for the edges of the hexagon
    } else {
        color = vec3(0.0, 0.0, 1.0); // Blue for the background
    }
    
    // Apply the final color to the fragment
    fragColor = vec4(color, 1.0);
}