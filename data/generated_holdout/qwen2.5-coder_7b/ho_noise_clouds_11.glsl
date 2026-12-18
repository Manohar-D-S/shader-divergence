uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the output image

// Perlin noise function
float pnoise(vec2 p, vec2 freq, vec2 lacunarity, vec2 persistence, int octaves) {
    float sum = 0.0;
    float amplitude = 1.0;
    float frequency = freq.x;
    float persistence = persistence.x;
    
    for (int i = 0; i < octaves; i++) {
        sum += amplitude * noise(vec2(frequency * p.x, frequency * p.y));
        amplitude *= persistence;
        frequency *= lacunarity;
    }
    
    return sum;
}

// Domain warping function
vec2 warp(vec2 p) {
    float scale = 0.1;
    float freq = 10.0;
    float lacunarity = 2.0;
    float persistence = 0.5;
    int octaves = 4;
    
    float noiseValue = pnoise(p, vec2(freq), vec2(lacunarity), vec2(persistence), octaves);
    return p + scale * vec2(noiseValue, noiseValue);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    
    // Domain warping
    uv = warp(uv);
    
    // Cloud noise
    float freq = 10.0;
    float lacunarity = 2.0;
    float persistence = 0.5;
    int octaves = 4;
    
    float noiseValue = pnoise(uv * freq, vec2(lacunarity), vec2(persistence), vec2(0.5), octaves);
    
    // Color mapping
    vec3 color = vec3(noiseValue);
    color = mix(vec3(0.8, 0.9, 1.0), vec3(1.0, 1.0, 1.0), noiseValue);
    
    fragColor = vec4(color, 1.0);
}