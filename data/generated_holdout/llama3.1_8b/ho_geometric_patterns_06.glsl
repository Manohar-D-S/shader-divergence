void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Truchet tile parameters
    float tileSize = 0.1;
    float tileSpacing = 0.05;

    // Calculate tile coordinates
    vec2 tileUV = floor(uv / tileSpacing) * tileSpacing;

    // Calculate tile pattern
    float tilePattern = sin((tileUV.x + iTime) * 10.0) * 0.5 + 0.5;
    tilePattern = step(tileUV.y, tilePattern);

    // Color the tiles
    vec3 col = vec3(0.0);
    if (mod(tileUV.x, tileSpacing) < tileSpacing * 0.5) {
        col = vec3(1.0, 0.0, 0.0); // Red
    } else {
        col = vec3(0.0, 1.0, 0.0); // Green
    }

    // Combine tile pattern and color
    col *= tilePattern;

    // Output the final color
    fragColor = vec4(col, 1.0);
}