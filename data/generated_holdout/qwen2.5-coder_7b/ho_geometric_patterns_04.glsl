void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based rotation
    float angle = iTime * 0.5;
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * (uv - 0.5) + 0.5;

    // Tiling
    float scale = 10.0;
    uv *= scale;

    // Geometric motif: concentric circles
    float dist = length(uv);
    float circle1 = smoothstep(0.2, 0.25, dist);
    float circle2 = smoothstep(0.4, 0.45, dist);
    float circle3 = smoothstep(0.6, 0.65, dist);

    // Combine circles
    float motif = circle1 + circle2 + circle3;

    // Color
    vec3 color = vec3(motif);

    // Output to screen
    fragColor = vec4(color, 1.0);
}