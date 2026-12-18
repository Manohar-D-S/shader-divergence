void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Hexagonal grid parameters
    float hexSize = 0.1;
    float hexSpacing = 0.2;

    // Calculate hexagon position
    float hexX = floor(uv.x / hexSpacing) * hexSpacing;
    float hexY = floor(uv.y / hexSpacing) * hexSpacing;

    // Calculate hexagon angle
    float hexAngle = atan(hexY - uv.y, hexX - uv.x);

    // Calculate distance from hexagon center
    float hexDist = distance(vec2(hexX, hexY), uv);

    // Animate hexagon size
    float hexSizeAnim = hexSize + sin(hexAngle + iTime) * 0.01;

    // Draw hexagon
    if (hexDist < hexSizeAnim) {
        // Hexagon color
        vec3 col = vec3(1.0, 0.5, 0.2);

        // Hexagon outline
        col = mix(col, vec3(1.0), smoothstep(hexSizeAnim - 0.01, hexSizeAnim, hexDist));

        // Output color
        fragColor = vec4(col, 1.0);
    } else {
        // Background color
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}