void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize the coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen

    // Time-based offset to create the tunnel effect
    float timeOffset = iTime * 0.5;

    // Create a cylindrical tunnel effect
    float radius = length(uv);
    float angle = atan(uv.y, uv.x);
    angle += timeOffset;

    // Map the angle to a color gradient
    float colorIndex = fract(angle / (2.0 * PI));
    vec3 color = vec3(0.0);

    // Neon color gradient
    if (colorIndex < 0.33) {
        color = vec3(0.0, 1.0, 0.0); // Green
    } else if (colorIndex < 0.66) {
        color = vec3(0.0, 0.0, 1.0); // Blue
    } else {
        color = vec3(1.0, 0.0, 0.0); // Red
    }

    // Add a glow effect
    float glow = smoothstep(0.4, 0.45, radius);
    color *= glow * 2.0;

    // Set the fragment color
    fragColor = vec4(color, 1.0);
}