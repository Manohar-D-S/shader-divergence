void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Input parameters
    vec2 iResolution = iResolution.xy; // Screen resolution
    float iTime = iTime; // Time in seconds

    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and rotate the UV coordinates
    float scale = 10.0;
    uv = uv * scale - 0.5;
    uv.x += sin(iTime * 0.5) * 0.1;
    uv.y += cos(iTime * 0.5) * 0.1;

    // Truchet tile pattern
    vec2 tile = floor(uv);
    vec2 tileOffset = fract(uv);
    vec2 tileA = vec2(0.0, 0.0);
    vec2 tileB = vec2(0.5, 0.5);

    // Determine which tile to use based on the tile coordinates
    if (tile.x + tile.y == 0.0) {
        tileA = tile;
        tileB = tile + vec2(0.5, 0.5);
    } else if (tile.x + tile.y == 1.0) {
        tileA = tile + vec2(0.5, 0.0);
        tileB = tile + vec2(0.0, 0.5);
    } else if (tile.x + tile.y == 2.0) {
        tileA = tile + vec2(0.5, 0.5);
        tileB = tile + vec2(0.0, 0.0);
    } else if (tile.x + tile.y == 3.0) {
        tileA = tile + vec2(0.0, 0.5);
        tileB = tile + vec2(0.5, 0.0);
    }

    // Calculate the color for each tile
    vec3 colorA = vec3(1.0, 0.0, 0.0); // Red tile
    vec3 colorB = vec3(0.0, 1.0, 0.0); // Green tile

    // Interpolate between the two colors based on the tile offset
    vec3 color = mix(colorA, colorB, smoothstep(0.0, 0.1, length(tileOffset - tileA)));

    // Apply a slight rotation to the color based on the tile coordinates
    color = mix(color, vec3(0.0, 0.0, 1.0), smoothstep(0.0, 0.1, length(tileOffset - tileB)));

    // Output the final color
    fragColor = vec4(color, 1.0);
}