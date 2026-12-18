void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time varying pixel color
    vec3 col = vec3(0.0);
    
    // Warp factor
    float warpFactor = 0.5 + 0.5 * sin(iTime * 2.0);
    
    // Distortion effect
    uv.x += sin(uv.y * 100.0 + iTime * 2.0) * warpFactor;
    uv.y += cos(uv.x * 100.0 + iTime * 2.0) * warpFactor;
    
    // Color gradient
    col.r = sin(uv.x * 100.0 + iTime * 0.5);
    col.g = cos(uv.y * 100.0 + iTime * 0.5);
    col.b = sin(uv.x * 100.0 + uv.y * 100.0 + iTime * 0.5);
    
    // Saturate the color
    col = clamp(col, 0.0, 1.0);
    
    // Output to screen
    fragColor = vec4(col, 1.0);
}