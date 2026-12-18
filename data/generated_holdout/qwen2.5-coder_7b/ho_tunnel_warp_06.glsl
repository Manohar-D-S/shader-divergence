void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and rotate the UV coordinates
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;
    uv = rotate(uv, iTime * 0.5);
    uv += 0.5;
    
    // Polar coordinates
    float r = length(uv);
    float theta = atan(uv.y, uv.x);
    
    // Tunnel effect
    float tunnel = sin(theta * 10.0 + r * 10.0 + iTime * 2.0) * 0.5 + 0.5;
    tunnel = pow(tunnel, 2.0);
    
    // Color
    vec3 color = vec3(tunnel);
    
    // Output the color
    fragColor = vec4(color, 1.0);
}

// Helper function to rotate a 2D vector
vec2 rotate(vec2 v, float angle)
{
    float s = sin(angle);
    float c = cos(angle);
    return mat2(c, -s, s, c) * v;
}