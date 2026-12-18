void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale the UV coordinates to create a grid
    uv *= 10.0;
    
    // Rotate the UV coordinates to create a pattern
    uv = rotate(uv, iTime * 0.5);
    
    // Create a checkerboard pattern
    vec2 grid = floor(uv);
    vec2 offset = fract(uv);
    float checker = step(0.5, offset.x + offset.y);
    
    // Create a Truchet pattern
    vec2 truchet = vec2(0.0);
    if (checker == 0.0) {
        truchet = vec2(0.0, 1.0);
    } else {
        truchet = vec2(1.0, 0.0);
    }
    
    // Apply the Truchet pattern to the grid
    vec2 truchetGrid = floor(uv + truchet);
    vec2 truchetOffset = fract(uv + truchet);
    float truchetChecker = step(0.5, truchetOffset.x + truchetOffset.y);
    
    // Combine the patterns
    vec3 color = vec3(0.0);
    if (truchetChecker == 0.0) {
        color = vec3(1.0, 0.0, 0.0); // Red
    } else {
        color = vec3(0.0, 1.0, 0.0); // Green
    }
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Helper function to rotate UV coordinates
vec2 rotate(vec2 uv, float angle)
{
    float cosA = cos(angle);
    float sinA = sin(angle);
    return mat2(cosA, -sinA, sinA, cosA) * uv;
}