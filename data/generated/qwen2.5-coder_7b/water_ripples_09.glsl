void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based distortion factor
    float time = iTime * 0.5;

    // Distort the UV coordinates based on sine of time and position
    uv.x += sin(time + uv.x * 10.0) * 0.02;
    uv.y += sin(time + uv.y * 10.0) * 0.02;

    // Calculate the color based on the distorted UV coordinates
    vec3 color = vec3(0.0);

    // Simple gradient for the pool surface
    color.r = smoothstep(0.0, 0.5, uv.y);
    color.g = smoothstep(0.0, 0.5, uv.y);
    color.b = smoothstep(0.0, 0.5, uv.y);

    // Add some shimmering effect
    color += sin(time + uv.x * 10.0) * 0.1;
    color += sin(time + uv.y * 10.0) * 0.1;

    // Clamp the color to ensure it stays within the valid range
    color = clamp(color, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(color, 1.0);
}