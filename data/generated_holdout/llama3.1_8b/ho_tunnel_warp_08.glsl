void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float time = iTime * 0.1;

    // Calculate tunnel position and size
    float tunnelX = sin(time + uv.x * 10.0) * 0.5 + 0.5;
    float tunnelY = sin(time + uv.y * 10.0) * 0.5 + 0.5;

    // Calculate distance from tunnel center
    float dist = length((uv - vec2(tunnelX, tunnelY)) * 2.0);

    // Color based on distance from tunnel center
    vec3 col = vec3(
        sin(dist * 10.0 + time),
        sin(dist * 10.0 + time + 3.14),
        sin(dist * 10.0 + time + 6.28)
    );

    // Brighten color to simulate neon effect
    col = col * 1.5;

    // Add some noise to the color
    col += 0.1 * sin(time + uv.x * 100.0 + uv.y * 100.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}