void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // iResolution is the resolution of the output image
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Normalize UV coordinates to the range [-1, 1]
    uv = uv * 2.0 - 1.0;
    
    // Rotate the UV coordinates based on time
    float angle = iTime * 0.5; // Adjust the rotation speed
    mat2 rot = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
    uv = rot * uv;
    
    // Polar coordinates transformation
    float r = length(uv);
    float theta = atan(uv.y, uv.x);
    
    // Create a tunnel effect by scaling the radius
    float tunnelScale = 1.0 + sin(theta * 10.0 + iTime * 2.0) * 0.5;
    r *= tunnelScale;
    
    // Map the polar coordinates back to Cartesian
    uv.x = r * cos(theta);
    uv.y = r * sin(theta);
    
    // Normalize UV coordinates again
    uv = uv * 0.5 + 0.5;
    
    // Apply a simple color gradient
    vec3 color = vec3(uv.x, uv.y, 0.5);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}