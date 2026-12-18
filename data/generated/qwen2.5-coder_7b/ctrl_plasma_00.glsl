void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and offset the UV coordinates
    uv = uv * 10.0 - 5.0;
    uv.x += iTime * 0.5;
    uv.y += iTime * 0.3;
    
    // Calculate the sine wave
    float sineWave = sin(uv.x) * cos(uv.y) * sin(uv.x * uv.y);
    
    // Normalize the sine wave value to [0, 1]
    sineWave = (sineWave + 1.0) * 0.5;
    
    // Apply a color gradient
    vec3 color = vec3(sineWave, sineWave * 0.7, sineWave * 0.5);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}