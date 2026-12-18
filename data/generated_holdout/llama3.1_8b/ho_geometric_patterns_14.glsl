void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Calculate the tile pattern
    float x = floor(uv.x * 10.0) + t;
    float y = floor(uv.y * 10.0) + t;

    // Use the modulo operator to create a repeating pattern
    float tileX = mod(x, 2.0);
    float tileY = mod(y, 2.0);

    // Color the tiles based on their position
    vec3 col;
    if (tileX < 1.0 && tileY < 1.0) {
        col = vec3(0.5, 0.5, 0.5); // Center tile
    } else if (tileX < 1.0) {
        col = vec3(1.0, 0.0, 0.0); // Left tile
    } else if (tileY < 1.0) {
        col = vec3(0.0, 1.0, 0.0); // Top tile
    } else {
        col = vec3(0.0, 0.0, 1.0); // Right tile
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}