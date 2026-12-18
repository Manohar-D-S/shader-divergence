void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Hexagonal grid parameters
    float hexSize = 0.1;
    float hexSpacing = 0.5;

    // Calculate hexagon position
    vec2 hexPos = floor((uv + 0.5) * hexSpacing) * hexSpacing;

    // Calculate hexagon color
    float hexAngle = atan(hexPos.y - uv.y, hexPos.x - uv.x);
    float hexDistance = length(hexPos - uv);
    float hexColor = sin(hexAngle + iTime * 0.1) * smoothstep(hexSize, hexSize + 0.01, hexDistance);

    // Output color
    fragColor = vec4(hexColor, 1.0);
}