void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and offset UV coordinates to create a grid of Truchet tiles
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Calculate the tile index
    int tileX = int(floor(uv.x * 2.0));
    int tileY = int(floor(uv.y * 2.0));

    // Calculate the tile's center
    vec2 tileCenter = vec2(float(tileX) / 2.0, float(tileY) / 2.0);

    // Calculate the distance from the current pixel to the tile center
    vec2 toCenter = uv - tileCenter;

    // Calculate the angle from the center to the current pixel
    float angle = atan(toCenter.y, toCenter.x);

    // Determine the tile type based on the angle
    int tileType = int(floor(angle / (PI / 2.0)));

    // Calculate the radius of the quarter-circle
    float radius = length(toCenter);

    // Determine if the pixel is inside the quarter-circle
    bool inside = radius < 0.5;

    // Set the color based on the tile type and whether the pixel is inside the quarter-circle
    if (tileType == 0) {
        fragColor = inside ? vec4(1.0, 0.0, 0.0, 1.0) : vec4(0.0, 0.0, 1.0, 1.0);
    } else if (tileType == 1) {
        fragColor = inside ? vec4(0.0, 1.0, 0.0, 1.0) : vec4(1.0, 0.0, 1.0, 1.0);
    } else if (tileType == 2) {
        fragColor = inside ? vec4(1.0, 1.0, 0.0, 1.0) : vec4(0.0, 1.0, 1.0, 1.0);
    } else if (tileType == 3) {
        fragColor = inside ? vec4(0.0, 0.0, 0.0, 1.0) : vec4(1.0, 1.0, 1.0, 1.0);
    }
}