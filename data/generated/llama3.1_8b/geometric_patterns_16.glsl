void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime;

    // Rotation angle
    float angle = time * 0.1;

    // Tile size
    float tileSize = 0.1;

    // Calculate tile coordinates
    vec2 tileCoord = floor(uv * 10.0) / 10.0;

    // Calculate tile position
    vec2 tilePos = tileCoord * tileSize;

    // Calculate tile rotation
    vec2 tileRot = vec2(sin(angle + tileCoord.x * 3.14), cos(angle + tileCoord.x * 3.14));

    // Calculate tile position with rotation
    vec2 tilePosRot = tilePos + tileRot * tileSize;

    // Calculate distance from tile center
    float dist = length(uv - tilePosRot);

    // Calculate color
    vec3 col = vec3(
        sin(dist * 10.0 + angle) * 0.5 + 0.5,
        sin(dist * 10.0 + angle + 3.14) * 0.5 + 0.5,
        sin(dist * 10.0 + angle + 6.28) * 0.5 + 0.5
    );

    // Output color
    fragColor = vec4(col, 1.0);
}