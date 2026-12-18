void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale the UV coordinates to create a more interesting effect
    uv = uv * 10.0 - 5.0;
    
    // Time-based scaling
    uv.x *= sin(iTime * 0.5);
    uv.y *= cos(iTime * 0.5);
    
    // Compute the sine wave
    float sineWave = sin(uv.x * 10.0 + uv.y * 10.0 + iTime * 2.0);
    
    // Normalize the sine wave to the range [0, 1]
    float color = (sineWave + 1.0) * 0.5;
    
    // Apply a smoothstep function to smooth the edges
    color = smoothstep(0.0, 1.0, color);
    
    // Set the fragment color
    fragColor = vec4(vec3(color), 1.0);
}