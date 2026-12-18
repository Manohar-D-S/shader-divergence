void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to [-1, 1]
    
    // Time-based parameters
    float t = iTime * 0.5;
    
    // Spiral effect
    float angle = atan(uv.y, uv.x);
    float radius = length(uv);
    float spiral = radius * cos(angle * 10.0 + t);
    
    // Rainbow colors
    float hue = fract(spiral * 0.1);
    vec3 color = vec3(0.0);
    color.r = smoothstep(0.0, 0.333, hue);
    color.g = smoothstep(0.333, 0.666, hue);
    color.b = smoothstep(0.666, 1.0, hue);
    
    // Brightness and contrast
    color = mix(vec3(0.5), color, 0.5);
    color = mix(vec3(0.0), color, 0.5);
    
    // Output final color
    fragColor = vec4(color, 1.0);
}