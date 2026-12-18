void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based rotation
    float angle = iTime * 0.5;

    // Convert to polar coordinates
    float r = length(uv - 0.5);
    float theta = atan(uv.y - 0.5, uv.x - 0.5);

    // Rotate the polar coordinates
    theta += angle;

    // Convert back to Cartesian coordinates
    vec2 rotatedUv = vec2(
        cos(theta) * r + 0.5,
        sin(theta) * r + 0.5
    );

    // Smooth the edges of the tunnel
    float edge = smoothstep(0.4, 0.5, r);

    // Color the tunnel
    vec3 color = vec3(edge, edge * 0.5, edge * 0.2);

    // Output the final color
    fragColor = vec4(color, 1.0);
}