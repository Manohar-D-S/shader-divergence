void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen

    // Time-based parameters
    float t = iTime * 0.5; // Adjust the speed of the plasma

    // Interference patterns
    float interference1 = sin(uv.x * 10.0 + t) * cos(uv.y * 10.0 + t);
    float interference2 = cos(uv.x * 15.0 + t) * sin(uv.y * 15.0 + t);
    float interference3 = sin(uv.x * 20.0 + t) * cos(uv.y * 20.0 + t);

    // Combine interference patterns
    float interference = interference1 + interference2 + interference3;

    // Normalize interference value
    interference = clamp(interference, -1.0, 1.0);

    // Color palette
    vec3 color1 = vec3(1.0, 0.0, 0.0); // Red
    vec3 color2 = vec3(0.0, 1.0, 0.0); // Green
    vec3 color3 = vec3(0.0, 0.0, 1.0); // Blue

    // Interpolate between colors based on interference
    vec3 color = mix(color1, color2, interference);
    color = mix(color, color3, interference * 0.5);

    // Add glow effect
    float glow = smoothstep(-0.1, 0.1, interference);
    color *= glow * 2.0;

    // Output final color
    fragColor = vec4(color, 1.0);
}