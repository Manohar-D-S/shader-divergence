void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    float time = iTime * 0.5; // Adjust the speed of the ripples

    // Calculate the distance from the center
    float dist = length(uv);

    // Create concentric ripples
    float ripple = sin(dist * 10.0 - time) * 0.5 + 0.5;

    // Apply a smooth step to create a more natural ripple effect
    ripple = smoothstep(0.4, 0.6, ripple);

    // Add a slight color variation
    vec3 color = vec3(ripple, ripple * 0.7, ripple * 0.5);

    // Fade out the edges
    color *= smoothstep(0.9, 1.0, dist);

    // Output the final color
    fragColor = vec4(color, 1.0);
}