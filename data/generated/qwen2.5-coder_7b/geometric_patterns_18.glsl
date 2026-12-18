void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Input parameters
    vec2 uv = fragCoord.xy / iResolution.xy;
    float time = iTime;

    // Truchet tile pattern parameters
    float scale = 0.15;
    float tile = scale * 2.0;
    float angle = time * 0.5;

    // Rotate UV coordinates
    mat2 rotation = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rotation * (uv * tile - vec2(0.5)) + vec2(0.5);

    // Truchet tile pattern
    vec2 grid = floor(uv * scale);
    vec2 offset = fract(uv * scale);
    vec2 pattern = vec2(0.0);

    if (grid.x + grid.y % 2.0 == 0.0)
    {
        pattern = vec2(0.5, 0.0);
    }
    else
    {
        pattern = vec2(0.0, 0.5);
    }

    // Interpolate between the two patterns
    vec2 tile1 = vec2(0.0, 0.0);
    vec2 tile2 = vec2(1.0, 1.0);
    vec2 tile = mix(tile1, tile2, step(offset.x, pattern.x) * step(offset.y, pattern.y));

    // Color based on the tile
    vec3 color = vec3(0.0);
    if (tile.x == 0.0 && tile.y == 0.0)
    {
        color = vec3(0.0, 0.0, 1.0); // Blue
    }
    else if (tile.x == 1.0 && tile.y == 1.0)
    {
        color = vec3(1.0, 0.0, 0.0); // Red
    }
    else if (tile.x == 0.0 && tile.y == 1.0)
    {
        color = vec3(0.0, 1.0, 0.0); // Green
    }
    else if (tile.x == 1.0 && tile.y == 0.0)
    {
        color = vec3(1.0, 1.0, 0.0); // Yellow
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}