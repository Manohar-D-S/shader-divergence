void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float time = iTime * 0.5;

    // Ripple effect parameters
    float rippleSpeed = 0.5;
    float rippleAmplitude = 0.05;

    // Calculate the distance from the center
    float dist = length(uv - vec2(0.5));

    // Create concentric waves
    float wave = rippleAmplitude * sin(dist * 10.0 + time * rippleSpeed);

    // Apply the wave effect to the UV coordinates
    uv.x += wave * 0.01;
    uv.y += wave * 0.01;

    // Clamp the UV coordinates to avoid out-of-bounds
    uv = clamp(uv, 0.0, 1.0);

    // Sample the color (simple gradient for water effect)
    vec3 color = mix(vec3(0.0, 0.2, 0.6), vec3(0.0, 0.4, 0.8), uv.y);

    // Output the final color
    fragColor = vec4(color, 1.0);
}