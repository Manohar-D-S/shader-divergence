void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5);
    vec2 offset = vec2(0.0);

    // Calculate gradient direction
    vec2 dir = vec2(sin(iTime), cos(iTime));

    // Calculate gradient color
    vec3 col = vec3(0.0);
    col += 0.5 + 0.5 * sin(3.14159 * (uv.x + dir.x));
    col += 0.5 + 0.5 * sin(3.14159 * (uv.y + dir.y));

    // Apply vignette
    float vignette = 1.0 - length(uv - center) * 2.0;
    col *= vignette;

    // Apply tone mapping
    col = col / (col + 1.0);

    // Output color
    fragColor = vec4(col, 1.0);
}