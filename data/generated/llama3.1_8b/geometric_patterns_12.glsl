void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Tile size and rotation
    float tileSize = 10.0;
    float rotation = sin(t) * 0.5 + 0.5;

    // Calculate tile coordinates
    vec2 tileUV = floor(uv * tileSize) + vec2(0.5, 0.5);

    // Rotate tile coordinates
    tileUV = vec2(
        cos(rotation) * tileUV.x - sin(rotation) * tileUV.y,
        sin(rotation) * tileUV.x + cos(rotation) * tileUV.y
    );

    // Draw a simple geometric shape (e.g. a square)
    if (abs(tileUV.x - floor(tileUV.x)) < 0.01 && abs(tileUV.y - floor(tileUV.y)) < 0.01) {
        fragColor = vec4(1.0, 0.0, 0.0, 1.0); // Red color for the square
    } else {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0); // Black color for the background
    }
}