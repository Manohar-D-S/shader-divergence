void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Resolution
    vec2 iResolution = vec2(800.0, 600.0);
    
    // Time
    float iTime = iGlobalTime;
    
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;
    
    // Scale and rotate
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;
    uv = rotate(uv, iTime * 0.5);
    uv += 0.5;
    
    // Interference pattern
    float interference = sin(uv.x * 10.0 + iTime * 2.0) * cos(uv.y * 10.0 + iTime * 2.0);
    interference = smoothstep(-0.2, 0.2, interference);
    
    // Color palette
    vec3 color1 = vec3(0.5, 0.0, 1.0);
    vec3 color2 = vec3(1.0, 0.5, 0.0);
    vec3 color3 = vec3(0.0, 1.0, 0.5);
    vec3 color4 = vec3(1.0, 1.0, 0.0);
    
    vec3 color = mix(color1, color2, interference);
    color = mix(color, color3, sin(uv.y * 10.0 + iTime * 0.5));
    color = mix(color, color4, cos(uv.x * 10.0 + iTime * 0.5));
    
    // Final color
    fragColor = vec4(color, 1.0);
}

// Helper function to rotate a 2D vector
vec2 rotate(vec2 v, float angle) {
    float s = sin(angle);
    float c = cos(angle);
    return mat2(c, -s, s, c) * v;
}