void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize the coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale the coordinates to create a grid
    uv *= 10.0;
    
    // Calculate the tile index
    int tileX = int(floor(uv.x));
    int tileY = int(floor(uv.y));
    
    // Calculate the tile position within the grid
    vec2 tilePos = vec2(tileX, tileY);
    
    // Calculate the tile offset within the grid
    vec2 tileOffset = uv - tilePos;
    
    // Calculate the angle for the quarter circle
    float angle = atan(tileOffset.y, tileOffset.x);
    
    // Determine the tile type based on the angle
    int tileType = int(floor(angle / (PI / 2.0)));
    
    // Calculate the color based on the tile type
    vec3 color = vec3(0.0);
    if (tileType == 0) {
        // Tile type 0: Quarter circle at the top-left
        if (tileOffset.x >= 0.0 && tileOffset.y >= 0.0) {
            color = vec3(1.0, 0.0, 0.0); // Red
        }
    } else if (tileType == 1) {
        // Tile type 1: Quarter circle at the top-right
        if (tileOffset.x >= 0.0 && tileOffset.y <= 0.0) {
            color = vec3(0.0, 1.0, 0.0); // Green
        }
    } else if (tileType == 2) {
        // Tile type 2: Quarter circle at the bottom-right
        if (tileOffset.x <= 0.0 && tileOffset.y <= 0.0) {
            color = vec3(0.0, 0.0, 1.0); // Blue
        }
    } else if (tileType == 3) {
        // Tile type 3: Quarter circle at the bottom-left
        if (tileOffset.x <= 0.0 && tileOffset.y >= 0.0) {
            color = vec3(1.0, 1.0, 0.0); // Yellow
        }
    }
    
    // Apply a smooth transition between tiles
    float dist = length(tileOffset);
    float smooth = smoothstep(0.0, 0.1, dist);
    color = mix(vec3(0.0), color, smooth);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}