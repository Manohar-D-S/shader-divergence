void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Marbled cloud noise parameters
    float scale = 10.0;
    float frequency = 10.0;
    float amplitude = 0.5;

    // Domain warping parameters
    float warping = 0.5;
    float warpingFrequency = 5.0;

    // Time-based noise parameters
    float timeScale = 0.1;

    // Calculate the base noise
    float baseNoise = sin(scale * (uv.x + uv.y) + iTime * timeScale) * amplitude;

    // Domain warping
    vec2 warpedUv = uv + baseNoise * warping * sin(warpingFrequency * uv.x + iTime * timeScale);
    warpedUv.x = fract(warpedUv.x);
    warpedUv.y = fract(warpedUv.y);

    // Calculate the final noise
    float finalNoise = sin(frequency * (warpedUv.x + warpedUv.y) + iTime * timeScale) * amplitude;

    // Output the color
    fragColor = vec4(vec3(finalNoise), 1.0);
}