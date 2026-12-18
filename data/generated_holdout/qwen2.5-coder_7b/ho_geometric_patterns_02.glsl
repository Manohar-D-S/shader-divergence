void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize the coordinates
    vec2 uv = fragCoord / iResolution.xy;
    
    // Scale the coordinates to create a checkerboard pattern
    uv *= 2.0;
    uv = fract(uv);
    
    // Determine the tile type based on the checkerboard pattern
    bool isTileA = (floor(uv.x) + floor(uv.y)) % 2.0 == 0.0;
    
    // Calculate the center of the tile
    vec2 center = uv * 2.0 - 1.0;
    
    // Calculate the radius of the quarter-circle
    float radius = 0.5;
    
    // Calculate the distance from the center of the tile to the current pixel
    float dist = length(center);
    
    // Calculate the angle from the center of the tile to the current pixel
    float angle = atan(center.y, center.x);
    
    // Determine if the pixel is inside the quarter-circle
    bool isInside = dist < radius && angle >= 0.0 && angle < 0.5 * PI;
    
    // Set the color based on whether the pixel is inside the quarter-circle
    vec3 color = isTileA ? vec3(1.0, 0.0, 0.0) : vec3(0.0, 0.0, 1.0);
    color = isInside ? color : vec3(1.0, 1.0, 1.0);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}