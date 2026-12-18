void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize the coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Time-based parameters
    float time = iTime * 0.5; // Adjust the speed of the waves
    
    // Create a rolling wave pattern
    float waveHeight = sin(uv.x * 10.0 + time) * 0.1; // Adjust the frequency and amplitude of the waves
    float waveOffset = sin(uv.y * 10.0 + time) * 0.1;
    
    // Combine the wave patterns
    float wave = waveHeight + waveOffset;
    
    // Create a gradient for the wave surface
    vec3 color = vec3(wave * 0.5 + 0.5); // Adjust the color range
    
    // Set the fragment color
    fragColor = vec4(color, 1.0);
}