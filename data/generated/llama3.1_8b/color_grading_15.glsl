void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Color grading
    vec3 col = vec3(
        sin((uv.x + t) * 10.0) * 0.5 + 0.5,
        sin((uv.y + t) * 10.0) * 0.5 + 0.5,
        sin((uv.x + uv.y + t) * 10.0) * 0.5 + 0.5
    );

    // Bloom-like glow
    float glow = 0.0;
    for (int i = 0; i < 5; i++) {
        vec2 offset = vec2(
            sin((uv.x + t + float(i)) * 10.0) * 0.1,
            sin((uv.y + t + float(i)) * 10.0) * 0.1
        );
        glow += texture2D(iChannel0, uv + offset).r;
    }
    glow = pow(glow, 0.5);

    // Combine color and glow
    col += col * glow * 0.1;

    // Output
    fragColor = vec4(col, 1.0);
}