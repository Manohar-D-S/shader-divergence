void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Center the origin at the center of the screen

    // Time-based parameters
    float t = iTime * 0.5; // Adjust the speed of the effect

    // Interference pattern
    float interference = sin(uv.x * 10.0 + t) * cos(uv.y * 10.0 + t) * 0.5 + 0.5;

    // Color palette
    vec3 colors[3];
    colors[0] = vec3(1.0, 0.0, 0.0); // Red
    colors[1] = vec3(0.0, 1.0, 0.0); // Green
    colors[2] = vec3(0.0, 0.0, 1.0); // Blue

    // Interpolate between colors based on interference
    vec3 color = mix(colors[0], colors[1], interference);
    color = mix(color, colors[2], interference);

    // Add glow effect
    float glow = smoothstep(0.4, 0.5, interference);
    color *= glow * 2.0;

    // Output the final color
    fragColor = vec4(color, 1.0);
}