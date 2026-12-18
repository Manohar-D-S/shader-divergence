void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Truchet tile size
    vec2 tile = vec2(0.5, 0.5);

    // Calculate tile position
    vec2 pos = floor(uv / tile) * tile;

    // Calculate tile offset
    vec2 offset = fract(uv / tile);

    // Draw tile
    if (offset.x < 0.5 && offset.y < 0.5) {
        // Top-left tile
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    } else if (offset.x < 0.5 && offset.y > 0.5) {
        // Top-right tile
        fragColor = vec4(1.0, 1.0, 1.0, 1.0);
    } else if (offset.x > 0.5 && offset.y < 0.5) {
        // Bottom-left tile
        fragColor = vec4(1.0, 0.0, 0.0, 1.0);
    } else {
        // Bottom-right tile
        fragColor = vec4(0.0, 1.0, 0.0, 1.0);
    }

    // Add some animation
    fragColor.rgb += sin(iTime * 10.0) * 0.1;
}