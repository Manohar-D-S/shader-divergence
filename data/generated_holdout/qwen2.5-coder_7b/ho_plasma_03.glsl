void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen

    // Time-based shift
    float timeShift = sin(iTime * 0.5) * 0.5 + 0.5;

    // Apply time shift to the UV coordinates
    uv.x += timeShift;

    // Plasma effect
    float plasma = sin(uv.x * 100.0 + uv.y * 100.0 + iTime * 5.0) * 0.5 + 0.5;
    plasma = pow(plasma, 2.0); // Squaring to make it more neon-like

    // Dim the color
    fragColor = vec4(plasma, plasma, plasma, 1.0);
    fragColor *= 0.5; // Dim the color further

    // Add a slight glow around the edges
    float glow = smoothstep(0.95, 1.0, length(uv));
    fragColor += vec4(1.0, 1.0, 1.0, 1.0) * glow * 0.5;
}