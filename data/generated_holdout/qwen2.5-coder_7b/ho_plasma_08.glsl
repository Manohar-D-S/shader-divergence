void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen

    // Time-based scaling factor
    float scale = 1.0 + sin(iTime) * 0.5;

    // Calculate the sine wave
    float sineWave = sin(uv.x * scale + iTime) * 0.5 + 0.5;

    // Calculate the plasma effect
    float plasma = sin(uv.y * scale + sineWave * 10.0 + iTime) * 0.5 + 0.5;

    // Color based on the plasma value
    vec3 color = vec3(plasma, plasma * 0.5, plasma * 0.3);

    // Output the final color
    fragColor = vec4(color, 1.0);
}