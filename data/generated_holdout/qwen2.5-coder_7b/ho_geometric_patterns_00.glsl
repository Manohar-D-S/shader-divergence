void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Scale and rotate the UV coordinates
    float scale = 10.0;
    uv = uv * scale - vec2(0.5);
    float angle = iTime * 0.5;
    uv = mat2(cos(angle), -sin(angle), sin(angle), cos(angle)) * uv;
    uv += vec2(0.5);

    // Tile the UV coordinates
    uv = fract(uv);

    // Create a pattern of squares and circles
    float square = step(0.4, uv.x) * step(0.4, uv.y);
    float circle = smoothstep(0.3, 0.35, length(uv - vec2(0.5)));

    // Combine the patterns
    float pattern = square + circle;

    // Color the pattern
    vec3 color = vec3(pattern);

    // Output the final color
    fragColor = vec4(color, 1.0);
}