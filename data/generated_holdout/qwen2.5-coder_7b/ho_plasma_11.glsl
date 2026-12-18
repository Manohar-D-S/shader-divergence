void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based shift
    float timeShift = sin(iTime * 0.5) * 0.5 + 0.5;

    // Create a radial gradient
    float dist = length(uv - vec2(0.5)) * 2.0;

    // Create a pulsating effect
    float pulse = sin(dist * 10.0 + iTime * 2.0) * 0.5 + 0.5;

    // Create a color gradient
    vec3 color = vec3(0.0, 0.0, 1.0); // Blue base color
    color = mix(color, vec3(0.0, 1.0, 0.0), pulse); // Add green
    color = mix(color, vec3(1.0, 0.0, 0.0), pulse); // Add red

    // Apply time-based shift to the color
    color = mix(color, vec3(1.0, 1.0, 1.0), timeShift);

    // Dim the color
    color *= 0.2;

    // Output the final color
    fragColor = vec4(color, 1.0);
}