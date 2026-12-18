void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent frequency and phase
    float t = iTime * 0.1;
    float freq = 10.0 + sin(t * 0.1) * 5.0;
    float phase = sin(t * 0.01) * 3.14;

    // Polar coordinates
    float r = length(uv);
    float theta = atan(uv.y, uv.x) + phase;

    // Twist the polar coordinates
    float twist = sin(theta * freq) * 0.1;
    r += twist * (uv.x - 0.5);
    theta += twist * (uv.y - 0.5);

    // Map to screen coordinates
    vec2 screenUV = vec2(r * cos(theta), r * sin(theta));

    // Color the tunnel
    vec3 col = vec3(0.5 + 0.5 * sin(theta * freq), 0.5 + 0.5 * cos(theta * freq), 0.5);

    // Output the final color
    fragColor = vec4(col, 1.0);
}