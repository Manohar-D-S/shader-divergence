out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate fractal Brownian motion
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

// Simple 2D noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    
    vec2 u = i + vec2(0.0, 0.0);
    vec2 v = i + vec2(1.0, 0.0);
    vec2 w = i + vec2(0.0, 1.0);
    vec2 x = i + vec2(1.0, 1.0);
    
    float a = dot(hash(u), f);
    float b = dot(hash(v), f - vec2(1.0, 0.0));
    float c = dot(hash(w), f - vec2(0.0, 1.0));
    float d = dot(hash(x), f - vec2(1.0, 1.0));
    
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

// Simple 2D hash function
vec2 hash(vec2 p) {
    return fract(sin(vec2(dot(p, vec2(127.1, 311.7)), dot(p, vec2(269.5, 183.3)))) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y-axis to match the Shadertoy coordinate system
    
    // Drift effect
    uv.x += iTime * 0.05;
    
    // Cloud parameters
    float freq = 2.0;
    float lacunarity = 2.0;
    float gain = 0.5;
    int octaves = 8;
    
    // Calculate FBM
    float cloud = fbm(uv, freq, lacunarity, gain, octaves);
    
    // Color the cloud
    vec3 color = vec3(cloud);
    color = mix(vec3(1.0, 1.0, 1.0), vec3(0.8, 0.8, 0.8), cloud); // White to light gray
    
    // Set the fragment color
    fragColor = vec4(color, 1.0);
}