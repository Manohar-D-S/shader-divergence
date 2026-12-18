void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip Y-axis

    // Time-based parameters
    float time = iTime * 0.5; // Adjust time speed

    // Flame parameters
    float flameHeight = 0.5; // Height of the flame
    float flameWidth = 0.1; // Width of the flame
    float flameIntensity = 0.8; // Intensity of the flame

    // Calculate distance from the center
    float dist = length(uv - vec2(0.5, 0.5));

    // Calculate flame intensity based on distance and time
    float intensity = smoothstep(flameHeight - flameWidth, flameHeight + flameWidth, dist);
    intensity *= sin(time + dist * 10.0) * 0.5 + 0.5;
    intensity *= smoothstep(0.0, 1.0, uv.y);

    // Apply flame color
    vec3 flameColor = vec3(1.0, 0.5, 0.0) * intensity * flameIntensity;

    // Set fragment color
    fragColor = vec4(flameColor, 1.0);
}