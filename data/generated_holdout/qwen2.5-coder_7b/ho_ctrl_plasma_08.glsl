void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and offset the coordinates to create a more interesting pattern
    uv = uv * 10.0 - 5.0;
    
    // Add time-based modulation to create a pulsing effect
    uv.x += sin(iTime) * 0.5;
    uv.y += cos(iTime) * 0.5;
    
    // Calculate the sine wave
    float sineWave = sin(uv.x * 10.0 + uv.y * 10.0 + iTime * 2.0);
    
    // Normalize the sine wave to create a plasma effect
    float plasma = (sineWave + 1.0) * 0.5;
    
    // Apply a smooth step to create a more organic look
    plasma = smoothstep(0.0, 1.0, plasma);
    
    // Set the final color
    fragColor = vec4(plasma, plasma, plasma, 1.0);
}