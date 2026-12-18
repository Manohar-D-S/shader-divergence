void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.1; // Adjust the speed of the plasma

    // Plasma effect parameters
    float scale = 100.0; // Scale factor for the plasma effect
    float intensity = 0.5; // Intensity of the plasma effect

    // Compute the plasma effect
    vec3 color = vec3(0.0);
    color.r = sin(scale * uv.x + t) * intensity;
    color.g = sin(scale * uv.y + t + 2.0) * intensity;
    color.b = sin(scale * (uv.x + uv.y) + t + 4.0) * intensity;

    // Apply a neon glow effect
    float glow = smoothstep(0.0, 0.1, length(color));
    color *= glow * 2.0;

    // Saturate the color to ensure it stays within the valid range
    color = clamp(color, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(color, 1.0);
}