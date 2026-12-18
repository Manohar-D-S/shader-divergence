void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based animation
    float t = iTime * 0.5;
    
    // Flame color
    vec3 flameColor = vec3(1.0, 0.5, 0.0);
    
    // Distance from the center
    float dist = length(uv - vec2(0.5, 0.5));
    
    // Flame intensity based on distance and time
    float intensity = smoothstep(0.2, 0.8, dist) * sin(t + dist * 10.0) * 0.5 + 0.5;
    
    // Apply flame color and intensity
    vec3 color = flameColor * intensity;
    
    // Add some glow around the flame
    float glow = smoothstep(0.1, 0.2, dist) * 0.5;
    color += glow * vec3(1.0, 0.8, 0.4);
    
    // Saturate the color to ensure it stays within the valid range
    color = clamp(color, 0.0, 1.0);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}