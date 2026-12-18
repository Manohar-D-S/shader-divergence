void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    // Time-based parameters
    float t = iTime * 0.5; // Slightly slower time for smoother effect

    // Interference pattern
    float interference = sin(uv.x * 20.0 + t) * cos(uv.y * 20.0 + t) * 0.5 + 0.5;

    // Color palette
    vec3 color1 = vec3(0.5, 0.0, 0.5); // Purple
    vec3 color2 = vec3(0.0, 0.5, 0.5); // Blue
    vec3 color3 = vec3(0.5, 0.5, 0.0); // Yellow
    vec3 color4 = vec3(0.0, 0.0, 0.5); // Dark blue

    // Interpolate between colors based on interference
    vec3 color = mix(mix(color1, color2, interference), mix(color3, color4, interference), interference);

    // Slight noise to add depth
    float noise = fract(sin(mod(dot(uv * 100.0, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
    color += noise * 0.1;

    // Final output
    fragColor = vec4(color, 1.0);
}