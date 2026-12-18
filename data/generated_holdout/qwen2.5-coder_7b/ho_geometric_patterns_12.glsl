void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based rotation
    float angle = iTime * 0.5;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * (uv - 0.5) + 0.5;

    // Tile size
    float tileSize = 0.2;

    // Tile coordinates
    vec2 tile = floor(uv / tileSize);

    // Tile pattern
    float pattern = step(0.5, fract(uv * 10.0));

    // Color based on tile pattern and time
    vec3 color = mix(vec3(0.1, 0.2, 0.3), vec3(0.8, 0.9, 1.0), pattern);

    // Animation effect
    color = mix(color, vec3(1.0, 0.5, 0.5), sin(iTime * 2.0 + tile.x * 10.0 + tile.y * 10.0) * 0.5 + 0.5);

    // Output color
    fragColor = vec4(color, 1.0);
}