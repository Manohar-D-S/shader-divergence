void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime * 0.1; // adjust this value to change the speed of the animation
    vec2 res = iResolution.xy;

    // Calculate the frequency and amplitude of the sine wave
    float freq = 10.0 + sin(t * 0.1) * 5.0;
    float amp = 0.5 + sin(t * 0.2) * 0.5;

    // Calculate the sine wave
    float s = sin(freq * 3.14159 * uv.x) * amp;

    // Add some noise to the sine wave
    float noise = sin(t * 0.5 + uv.x * 10.0) * 0.1;
    s += noise;

    // Map the sine wave to the range [0, 1]
    s = (s + 1.0) / 2.0;

    // Color the sine wave
    vec3 col = vec3(s, s, s);

    // Output the final color
    fragColor = vec4(col, 1.0);
}