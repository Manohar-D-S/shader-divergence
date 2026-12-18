void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Hexagonal grid parameters
    float hexSize = 0.1;
    float hexSpacing = 0.05;
    float hexOffset = 0.5;

    // Calculate hexagon position
    vec2 hexPos = vec2(
        floor((uv.x + hexOffset) / hexSize) * hexSize + hexSpacing * (floor((uv.x + hexOffset) / hexSize) % 2.0),
        floor((uv.y + hexOffset) / hexSize) * hexSize
    );

    // Calculate hexagon rotation
    float hexAngle = atan(hexPos.y - uv.y, hexPos.x - uv.x);

    // Calculate hexagon color
    vec3 hexColor = vec3(
        sin(hexAngle + iTime * 0.1) * 0.5 + 0.5,
        sin(hexAngle + iTime * 0.2) * 0.5 + 0.5,
        sin(hexAngle + iTime * 0.3) * 0.5 + 0.5
    );

    // Draw hexagon
    float hexRadius = hexSize / 2.0;
    float hexDistance = distance(hexPos, uv);
    float hexAlpha = smoothstep(hexRadius - hexSpacing, hexRadius, hexDistance);

    // Output color
    fragColor = vec4(hexColor * hexAlpha, 1.0);
}