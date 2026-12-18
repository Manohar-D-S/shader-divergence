// Shadertoy-style GLSL shader for fractal noise clouds
// Author: Your Name
// Date: YYYY-MM-DD

// Function to generate fractal noise
float fractalNoise(vec2 p) {
    float n = 0.0;
    float f = 1.0;
    float a = 0.5;
    float gain = 0.5;
    float persistence = 0.5;
    float lacunarity = 2.0;
    
    for (int i = 0; i < 8; i++) {
        n += a * noise(p * f);
        f *= lacunarity;
        a *= persistence;
    }
    
    return n;
}

// Function to generate noise using Perlin noise
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float n = 0.0;
    
    n += u.x * u.y * (noise(i + vec2(0.0, 0.0)) * 0.5 + noise(i + vec2(1.0, 0.0)) * 0.5);
    n += u.x * (1.0 - u.y) * (noise(i + vec2(0.0, 1.0)) * 0.5 + noise(i + vec2(1.0, 1.0)) * 0.5);
    n += (1.0 - u.x) * u.y * (noise(i + vec2(0.0, 0.0)) * 0.5 + noise(i + vec2(0.0, 1.0)) * 0.5);
    n += (1.0 - u.x) * (1.0 - u.y) * (noise(i + vec2(1.0, 0.0)) * 0.5 + noise(i + vec2(1.0, 1.0)) * 0.5);
    
    return n;
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y-axis
    
    // Time-based offset
    uv.x += iTime * 0.1;
    
    // Fractal noise
    float noiseValue = fractalNoise(uv * 10.0);
    
    // Cloud color
    vec3 cloudColor = vec3(1.0, 1.0, 1.0) * noiseValue;
    
    // Sky color
    vec3 skyColor = vec3(0.0, 0.7, 1.0);
    
    // Blend sky and cloud colors
    vec3 finalColor = mix(skyColor, cloudColor, noiseValue);
    
    // Output the final color
    fragColor = vec4(finalColor, 1.0);
}