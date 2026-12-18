void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based animation
    float t = iTime * 0.5;
    
    // Scale the UV coordinates to create a tall column
    uv.y *= 2.0;
    
    // Create a radial effect
    float dist = length(uv - vec2(0.5, 0.5));
    
    // Flame color based on distance and time
    vec3 color = vec3(1.0, 0.5, 0.0) * exp(-dist * 10.0) * sin(t + dist * 10.0);
    
    // Add some flicker
    color *= 0.5 + 0.5 * sin(t * 10.0);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}