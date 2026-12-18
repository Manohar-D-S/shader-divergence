void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based parameters
    float time = iTime * 0.5;
    
    // Distance from the center
    float dist = length(uv - 0.5);
    
    // Throbbing effect
    float throbbing = sin(time + dist * 10.0) * 0.5 + 0.5;
    
    // Color based on distance and throbbing effect
    vec3 color = mix(vec3(0.0, 0.0, 0.0), vec3(1.0, 0.5, 0.0), dist) * throbbing;
    
    // Slight glow around the center
    color += vec3(1.0, 0.5, 0.0) * smoothstep(0.4, 0.5, dist);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}