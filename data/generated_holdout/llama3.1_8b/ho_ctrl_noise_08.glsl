uniform float iTime;
uniform vec2 iResolution;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Scale and offset UV coordinates to fit the sky
    uv = uv * 2.0 - 1.0;

    // Calculate the frequency and amplitude of the clouds
    float freq = 0.01 + sin(iTime * 0.1) * 0.005;
    float amp = 0.5 + sin(iTime * 0.2) * 0.1;

    // Calculate the FBMC noise
    float fbmc = fbmcNoise(uv * freq, 6.0);

    // Add some noise to the clouds
    fbmc += sin(uv.x * 10.0 + iTime * 0.5) * 0.1;

    // Map the noise to a color
    vec3 col = vec3(0.5 + fbmc * 0.5, 0.5 + fbmc * 0.5, 0.5 + fbmc * 0.5);

    // Add some contrast to the clouds
    col = col * 1.2 + 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}

// FBMC noise function
float fbmcNoise(vec2 p, float lacunarity) {
    float freq = 1.0;
    float amp = 0.5;
    float sum = 0.0;

    for (int i = 0; i < 6; i++) {
        sum += amp * sin(freq * p.x + iTime * 0.1);
        freq *= lacunarity;
        amp *= 0.5;
    }

    return sum;
}