out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Simple fractal noise function
float fractalNoise(vec2 p) {
    float f = 0.0;
    float a = 0.5;
    float n = 1.0;
    for (int i = 0; i < 8; i++) {
        f += a * noise(p * n);
        n *= 2.0;
        a *= 0.5;
    }
    return f;
}

// Simple noise function using Perlin noise
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float n = dot(i, vec2(127.1, 311.7));
    return mix(mix(mix(hash(i + vec2(0.0, 0.0)), hash(i + vec2(1.0, 0.0)), u.x), 
                   mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x), u.y),
               mix(mix(hash(i + vec2(0.0, 0.0)), hash(i + vec2(1.0, 0.0)), u.x), 
                   mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x), u.y), u.z);
}

// Hash function for noise
float hash(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    // Drift effect
    uv.x += iTime * 0.1;

    // Fractal noise
    float noiseValue = fractalNoise(uv * 10.0);

    // Cloud color
    vec3 cloudColor = vec3(1.0, 1.0, 1.0) * noiseValue;

    // Sky color
    vec3 skyColor = vec3(0.5, 0.7, 1.0) * (1.0 - noiseValue);

    // Combine cloud and sky colors
    fragColor = vec4(mix(cloudColor, skyColor, noiseValue), 1.0);
}