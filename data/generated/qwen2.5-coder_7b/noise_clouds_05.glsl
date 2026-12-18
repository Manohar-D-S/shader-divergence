// Shadertoy-style GLSL shader for soft FBM cloud layers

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

// Function to calculate noise using Perlin noise
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float n = i.x + i.y * 57.0;
    return mix(mix(mix(hash(n + 0.0), hash(n + 1.0), u.x), mix(hash(n + 57.0), hash(n + 58.0), u.x), u.y),
               mix(mix(hash(n + 57.0), hash(n + 58.0), u.x), mix(hash(n + 114.0), hash(n + 115.0), u.x), u.y), u.x);
}

// Hash function to generate pseudo-random numbers
float hash(float n) {
    return fract(sin(n) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float freq = 1.0;
    float lacunarity = 2.0;
    float gain = 0.5;
    int octaves = 8;

    float cloud = fbm(uv * scale + time, freq, lacunarity, gain, octaves);
    cloud = smoothstep(0.0, 1.0, cloud);

    vec3 color = vec3(cloud);
    color = mix(vec3(1.0, 1.0, 1.0), vec3(0.8, 0.8, 0.8), cloud);
    color = pow(color, vec3(1.0 / 2.2));

    fragColor = vec4(color, 1.0);
}