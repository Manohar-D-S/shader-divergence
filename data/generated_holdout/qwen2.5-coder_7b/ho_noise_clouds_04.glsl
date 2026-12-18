// Shadertoy-compatible GLSL shader for drifting FBM clouds
// Only iTime and iResolution are used as inputs

// Function to calculate FBM
float fbm(vec2 p, float freq, float lacunarity, float gain, int octaves) {
    float sum = 0.0;
    float amp = 1.0;
    float freqScale = freq;
    for (int i = 0; i < octaves; i++) {
        sum += amp * noise(p * freqScale);
        freqScale *= lacunarity;
        amp *= gain;
    }
    return sum;
}

// Function to calculate noise
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = i + vec2(0.0, 1.0);
    vec2 v = i + vec2(1.0, 0.0);
    vec2 w = i + vec2(1.0, 1.0);
    return mix(mix(mix(dot(f, vec2(12.9898, 78.233)), dot(f - vec2(1.0, 0.0), vec2(12.9898, 78.233)), f.x), dot(f - vec2(0.0, 1.0), vec2(12.9898, 78.233)), f.y),
               mix(mix(dot(f - vec2(1.0, 0.0), vec2(12.9898, 78.233)), dot(f - vec2(1.0, 1.0), vec2(12.9898, 78.233)), f.x), dot(f - vec2(0.0, 1.0), vec2(12.9898, 78.233)), f.y), f.x);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip Y-axis

    // Drift effect
    uv.x += iTime * 0.05;

    // Cloud parameters
    float freq = 10.0;
    float lacunarity = 2.0;
    float gain = 0.5;
    int octaves = 8;

    // Calculate FBM
    float cloud = fbm(uv * 10.0, freq, lacunarity, gain, octaves);

    // Color
    vec3 color = vec3(cloud * 0.5 + 0.5);

    // Sky gradient
    vec3 skyColor = vec3(0.2, 0.6, 1.0);
    vec3 groundColor = vec3(0.8, 0.8, 0.6);
    float skyFactor = uv.y * 0.5 + 0.5;
    vec3 finalColor = mix(skyColor, groundColor, skyFactor);

    // Combine cloud and sky
    fragColor = vec4(mix(finalColor, color, cloud * 0.5), 1.0);
}