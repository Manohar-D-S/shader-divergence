// Fractal Noise Function
float fractalNoise(vec2 p, float scale) {
    float n = 0.0;
    float a = 0.5;
    float f = 1.0;
    for (int i = 0; i < 8; i++) {
        n += a * noise(p * scale * f);
        scale *= 2.0;
        f *= 2.0;
        a *= 0.5;
    }
    return n;
}

// Main Image Function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0 + sin(time) * 2.0;
    float noiseValue = fractalNoise(uv * scale, 1.0);

    // Cloud Color
    vec3 cloudColor = vec3(1.0, 1.0, 1.0) * (1.0 - noiseValue * 0.5);

    // Sky Color
    vec3 skyColor = vec3(0.8, 0.9, 1.0);

    // Blend Cloud and Sky
    float skyFactor = 1.0 - uv.y * 0.5;
    vec3 finalColor = mix(skyColor, cloudColor, skyFactor);

    // Output Color
    fragColor = vec4(finalColor, 1.0);
}