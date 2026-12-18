void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale the coordinates to create a more dynamic effect
    uv *= 10.0;
    
    // Time-based sine wave
    float time = iTime * 0.5;
    
    // Calculate the sine wave for each component
    float sineX = sin(uv.x + time);
    float sineY = sin(uv.y + time);
    
    // Combine the sine waves to create a plasma effect
    float plasma = (sineX + sineY) * 0.5;
    
    // Normalize the plasma value to the range [0, 1]
    plasma = clamp(plasma, 0.0, 1.0);
    
    // Create a color gradient
    vec3 color = vec3(plasma);
    
    // Apply a smooth step to create a more natural look
    color = smoothstep(0.0, 1.0, color);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}