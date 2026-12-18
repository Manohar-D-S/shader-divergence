void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time varying pixel color
    vec3 col = vec3(0.0);
    
    // Interference pattern
    float t = iTime * 0.5;
    float scale = 10.0;
    float freq = 10.0;
    
    // Interference colors
    vec3 color1 = vec3(1.0, 0.0, 0.0);
    vec3 color2 = vec3(0.0, 1.0, 0.0);
    vec3 color3 = vec3(0.0, 0.0, 1.0);
    
    // Compute interference patterns
    float pattern1 = sin(scale * uv.x * freq + t) * cos(scale * uv.y * freq + t);
    float pattern2 = sin(scale * uv.x * freq + t + 2.0) * cos(scale * uv.y * freq + t + 2.0);
    float pattern3 = sin(scale * uv.x * freq + t + 4.0) * cos(scale * uv.y * freq + t + 4.0);
    
    // Combine patterns with colors
    col += pattern1 * color1;
    col += pattern2 * color2;
    col += pattern3 * color3;
    
    // Saturate and output the color
    fragColor = vec4(clamp(col, 0.0, 1.0), 1.0);
}