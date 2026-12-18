void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and rotate the UV coordinates
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;
    uv = rotate(uv, iTime * 0.5);
    
    // Compute the distance from the center
    float dist = length(uv);
    
    // Compute the angle
    float angle = atan(uv.y, uv.x);
    
    // Compute the color based on the distance and angle
    vec3 color = vec3(0.0);
    for (int i = 0; i < 3; i++) {
        float t = angle + float(i) * (2.0 * PI / 3.0);
        float c = sin(dist * 10.0 + t * 10.0 + iTime * 2.0);
        color += vec3(c, c, c) * vec3(1.0, 0.5, 0.0);
    }
    
    // Saturate the color
    color = clamp(color, 0.0, 1.0);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Helper function to rotate a 2D vector
vec2 rotate(vec2 v, float a) {
    return mat2(cos(a), -sin(a), sin(a), cos(a)) * v;
}