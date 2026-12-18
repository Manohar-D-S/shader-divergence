void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time varying pixel color
    vec3 col = vec3(0.0);
    
    // Spiral effect
    float angle = atan(uv.x, uv.y);
    float radius = length(uv);
    float spiral = angle * radius * 10.0 + iTime * 0.5;
    
    // Rainbow plasma effect
    float r = sin(spiral + 0.0) * 0.5 + 0.5;
    float g = sin(spiral + 2.0) * 0.5 + 0.5;
    float b = sin(spiral + 4.0) * 0.5 + 0.5;
    
    // Combine colors
    col = vec3(r, g, b);
    
    // Output to screen
    fragColor = vec4(col, 1.0);
}