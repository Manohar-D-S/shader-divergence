void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for wave movement
    float t = iTime * 0.1;

    // Wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate wave height at current position
    float waveHeight = sin((uv.x + t) * freq) * amp;

    // Add some noise to the wave height for extra realism
    waveHeight += sin((uv.y + t) * 5.0) * 0.1;

    // Draw the wave surface
    vec3 col = vec3(0.0);
    if (waveHeight > 0.0) {
        col = vec3(0.2, 0.4, 0.8); // Blue color for the wave
    } else {
        col = vec3(0.8, 0.8, 0.8); // Light gray color for the background
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}