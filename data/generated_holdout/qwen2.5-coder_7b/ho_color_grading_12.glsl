void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based gradient parameters
    float t = iTime * 0.5;
    float gradientScale = sin(t) * 0.5 + 0.5;
    
    // Create a procedural gradient
    vec3 gradient = mix(vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), uv.x * gradientScale);
    gradient = mix(gradient, vec3(0.0, 1.0, 0.0), uv.y * gradientScale);
    
    // Apply vignette
    float vignette = smoothstep(0.8, 1.0, length(uv - 0.5));
    gradient *= vignette;
    
    // Tone mapping
    gradient = gradient / (gradient + 1.0);
    
    // Output the final color
    fragColor = vec4(gradient, 1.0);
}