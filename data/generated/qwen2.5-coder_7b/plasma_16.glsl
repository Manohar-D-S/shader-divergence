void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Resolution
    vec2 iResolution = vec2(800.0, 600.0);
    
    // Time
    float iTime = 0.0; // This will be set by the host environment
    
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;
    
    // Scale and center the coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    
    // Time-based parameters
    float t = iTime * 0.5;
    
    // Plasma effect
    float plasma = sin(uv.x * 10.0 + t) * 0.5 + 0.5;
    plasma += sin(uv.y * 10.0 + t * 0.5) * 0.5 + 0.5;
    plasma += sin(uv.x * 20.0 + t * 0.25) * 0.5 + 0.5;
    plasma += sin(uv.y * 20.0 + t * 0.5) * 0.5 + 0.5;
    
    // Color mapping
    vec3 color = vec3(plasma);
    color = mix(vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), color);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}