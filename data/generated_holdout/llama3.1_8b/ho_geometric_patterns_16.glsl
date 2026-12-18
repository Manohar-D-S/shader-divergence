void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Tile size and rotation
    float tileSize = 0.1;
    float rotation = iTime * 0.1;

    // Calculate tile position and rotation
    vec2 tilePos = floor(uv / tileSize);
    vec2 tileUV = fract(uv / tileSize);
    tileUV -= 0.5;
    tileUV *= 2.0;
    tileUV += 1.0;

    // Rotate tile
    mat2 rotationMatrix = mat2(
        cos(rotation), -sin(rotation),
        sin(rotation),  cos(rotation)
    );
    tileUV = rotationMatrix * tileUV;

    // Draw tile
    vec3 col = vec3(0.0);
    if (tileUV.x > -0.5 && tileUV.x < 0.5 && tileUV.y > -0.5 && tileUV.y < 0.5) {
        col = vec3(1.0, 0.0, 0.0); // Red
    } else if (tileUV.x > 0.5 && tileUV.x < 1.5 && tileUV.y > -0.5 && tileUV.y < 0.5) {
        col = vec3(0.0, 1.0, 0.0); // Green
    } else if (tileUV.x > -0.5 && tileUV.x < 0.5 && tileUV.y > 0.5 && tileUV.y < 1.5) {
        col = vec3(0.0, 0.0, 1.0); // Blue
    } else if (tileUV.x > 0.5 && tileUV.x < 1.5 && tileUV.y > 0.5 && tileUV.y < 1.5) {
        col = vec3(1.0, 1.0, 0.0); // Yellow
    }

    // Output
    fragColor = vec4(col, 1.0);
}