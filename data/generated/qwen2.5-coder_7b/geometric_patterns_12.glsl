void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Scale and rotation
    float scale = 10.0;
    float rotation = iTime * 0.5;
    mat2 rot = mat2(cos(rotation), -sin(rotation), sin(rotation), cos(rotation));
    uv = (uv - 0.5) * scale * rot + 0.5;

    // Tiling
    uv = fract(uv);

    // Geometric pattern
    float pattern = abs(uv.x - uv.y) + abs(uv.x + uv.y);
    pattern = smoothstep(0.2, 0.3, pattern);

    // Color based on pattern
    col = vec3(pattern);

    // Output to screen
    fragColor = vec4(col, 1.0);
}