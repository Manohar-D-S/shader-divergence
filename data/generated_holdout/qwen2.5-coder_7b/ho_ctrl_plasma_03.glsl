void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based shifting
    float time = iTime * 0.5;
    uv.x += sin(time * 2.0 + uv.y * 10.0) * 0.05;
    uv.y += cos(time * 2.0 + uv.x * 10.0) * 0.05;
    
    // Plasma effect
    float dist = length(uv - vec2(0.5));
    float color = sin(dist * 100.0 - time * 10.0) * 0.5 + 0.5;
    
    // Dimming effect
    color *= 0.2;
    
    // Clamp to [0, 1]
    color = clamp(color, 0.0, 1.0);
    
    // Set fragment color
    fragColor = vec4(vec3(color), 1.0);
}