void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset
    float t = iTime * 0.01;

    // Frequency and amplitude for the noise
    float freq = 10.0;
    float amp = 0.5;

    // Domain warping parameters
    float warpFreq = 2.0;
    float warpAmp = 0.1;

    // Calculate the noise value using domain warping
    float noise = 0.0;
    for (int i = 0; i < 10; i++) {
        float x = uv.x + sin((uv.y + t) * warpFreq) * warpAmp;
        float y = uv.y + sin((uv.x + t) * warpFreq) * warpAmp;
        noise += sin((x * freq + y * freq) * amp) * 0.1;
    }

    // Color the noise value
    vec3 col = vec3(noise);

    // Output the final color
    fragColor = vec4(col, 1.0);
}