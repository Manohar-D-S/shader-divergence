void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0,1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based rotation
    float angle = iTime * 0.5;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * (uv - 0.5) + 0.5;

    // Scale to create tiles
    uv *= 4.0;

    // Truchet-tile pattern
    vec2 tile = floor(uv);
    vec2 tileOffset = fract(uv);
    vec2 tileFlip = step(0.5, tileOffset);
    vec2 tilePattern = step(0.5, abs(tileOffset - 0.25));

    // Interpolate between patterns
    vec2 pattern = mix(tilePattern, 1.0 - tilePattern, tileFlip);

    // Color based on pattern
    vec3 color = vec3(0.0);
    if (pattern.x == 1.0 && pattern.y == 1.0) {
        color = vec3(1.0, 0.0, 0.0); // Red
    } else if (pattern.x == 1.0 && pattern.y == 0.0) {
        color = vec3(0.0, 1.0, 0.0); // Green
    } else if (pattern.x == 0.0 && pattern.y == 1.0) {
        color = vec3(0.0, 0.0, 1.0); // Blue
    } else if (pattern.x == 0.0 && pattern.y == 0.0) {
        color = vec3(1.0, 1.0, 1.0); // White
    }

    // Output the color
    fragColor = vec4(color, 1.0);
}