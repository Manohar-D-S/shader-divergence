void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Hexagonal cell size
    float cellSize = 0.1;

    // Hexagonal cell offset
    float cellOffset = 0.5;

    // Calculate hexagonal cell coordinates
    vec2 hexCoord = floor((uv + cellOffset) * 6.0) / 6.0;

    // Calculate hexagonal cell position
    vec2 hexPos = hexCoord * cellSize;

    // Calculate distance from center of hexagon
    float dist = length(hexPos - uv);

    // Calculate animation offset
    float animOffset = sin(iTime * 10.0);

    // Calculate final hexagonal cell position
    vec2 finalPos = hexPos + vec2(sin(animOffset), cos(animOffset)) * cellSize * 0.5;

    // Calculate final distance from center of hexagon
    float finalDist = length(finalPos - uv);

    // Draw hexagonal cell
    if (finalDist < cellSize * 0.5)
    {
        fragColor = vec4(1.0, 1.0, 1.0, 1.0);
    }
    else
    {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}