uniform float iTime;
uniform vec2 iResolution;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize the fragment coordinates
    vec2 uv = fragCoord / iResolution.xy;

    // Calculate the frequency and amplitude of the noise
    float freq = 10.0;
    float amp = 0.5;

    // Calculate the noise value
    float noise = cloudNoise(uv * freq, iTime * 0.1);

    // Add some layering to the noise
    float layer1 = noise;
    float layer2 = cloudNoise((uv + 0.1) * freq, iTime * 0.2);
    float layer3 = cloudNoise((uv + 0.2) * freq, iTime * 0.3);
    float layer4 = cloudNoise((uv + 0.3) * freq, iTime * 0.4);

    // Combine the layers
    float finalNoise = (layer1 + layer2 + layer3 + layer4) / 4.0;

    // Map the noise value to a color
    vec3 col = vec3(finalNoise);

    // Output the final color
    fragColor = vec4(col, 1.0);
}

// Cloud noise function
float cloudNoise(vec2 uv, float time) {
    // Calculate the frequency and amplitude of the noise
    float freq = 10.0;
    float amp = 0.5;

    // Calculate the noise value
    float noise = 0.0;
    for (int i = 0; i < 10; i++) {
        float x = uv.x + iTime * 0.1 + i * 0.1;
        float y = uv.y + iTime * 0.2 + i * 0.2;
        float dist = length(vec2(x, y));
        noise += sin(dist * freq + time) * amp;
    }

    // Return the noise value
    return noise;
}