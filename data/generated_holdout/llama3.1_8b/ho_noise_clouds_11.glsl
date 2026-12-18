void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime * 0.1;
    vec2 res = iResolution.xy;

    // Domain warp
    vec2 p = vec2(
        (uv.x + sin(time + uv.y * 10.0)) * 0.5 + 0.5,
        (uv.y + sin(time + uv.x * 10.0)) * 0.5 + 0.5
    );

    // Cloud noise
    float cloud = 0.0;
    for (int i = 0; i < 16; i++) {
        vec2 n = p + vec2(
            sin(p.x * 10.0 + i * 0.1),
            sin(p.y * 10.0 + i * 0.1)
        ) * 0.1;
        cloud += sin(n.x * 10.0 + n.y * 10.0 + time) * 0.05;
    }

    // Output
    fragColor = vec4(clamp(cloud + 0.5, 0.0, 1.0), 1.0);
}