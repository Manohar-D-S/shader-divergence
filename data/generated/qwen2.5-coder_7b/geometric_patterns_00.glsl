void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based rotation
    float angle = iTime * 0.5;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = (uv - 0.5) * rot + 0.5;

    // Tile size
    float tileSize = 0.1;

    // Tile coordinates
    vec2 tile = floor(uv / tileSize);

    // Tile pattern
    float pattern = step(0.5, fract(uv / tileSize));

    // Color based on pattern
    vec3 color = mix(vec3(0.8, 0.2, 0.2), vec3(0.2, 0.8, 0.2), pattern);

    // Output color
    fragColor = vec4(color, 1.0);
}