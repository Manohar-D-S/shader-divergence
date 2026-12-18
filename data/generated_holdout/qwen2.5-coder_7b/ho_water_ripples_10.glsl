void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // iTime is the time in seconds since the start of the simulation
    // iResolution is the resolution of the output image (width, height)

    vec2 uv = fragCoord.xy / iResolution.xy; // Normalize coordinates to [0, 1]
    uv.y = 1.0 - uv.y; // Flip the Y-axis to match the standard UV coordinate system

    vec3 waterColor = vec3(0.0, 0.5, 1.0); // Blue color for the water
    vec3 dropColor = vec3(0.0, 0.0, 0.0); // Black color for the raindrops

    float dropCount = 100.0; // Number of raindrops
    float dropRadius = 0.01; // Radius of each raindrop

    // Simulate raindrops
    for (float i = 0.0; i < dropCount; i++) {
        float dropX = fract(iTime * 0.1 + i / dropCount) * 2.0 - 1.0; // Random X position
        float dropY = fract(iTime * 0.2 + i / dropCount) * 2.0 - 1.0; // Random Y position
        float dropSize = fract(iTime * 0.3 + i / dropCount) * 0.02 + 0.01; // Random size

        vec2 dropPos = vec2(dropX, dropY);
        float dropDist = length(uv - dropPos); // Distance from the current pixel to the drop

        if (dropDist < dropSize) {
            fragColor.rgb += dropColor * (1.0 - dropDist / dropSize); // Draw the drop
        }
    }

    // Draw the water surface
    fragColor.rgb = waterColor;

    // Add some noise to simulate water ripples
    float noise = fract(sin(dot(uv * 10.0, vec2(12.9898, 78.233))) * 43758.5453);
    fragColor.rgb += vec3(noise) * 0.1;
}