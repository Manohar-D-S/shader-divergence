void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5;

    // Color components
    vec3 color = vec3(0.0);

    // Interference patterns
    float interference1 = sin(uv.x * 10.0 + t) * cos(uv.y * 10.0 + t) * 0.5 + 0.5;
    float interference2 = cos(uv.x * 15.0 - t) * sin(uv.y * 15.0 - t) * 0.5 + 0.5;
    float interference3 = sin(uv.x * 20.0 + t * 0.5) * cos(uv.y * 20.0 + t * 0.5) * 0.5 + 0.5;

    // Combine interference patterns
    color += interference1 * vec3(1.0, 0.0, 0.0);
    color += interference2 * vec3(0.0, 1.0, 0.0);
    color += interference3 * vec3(0.0, 0.0, 1.0);

    // Saturate the color
    color = clamp(color, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(color, 1.0);
}