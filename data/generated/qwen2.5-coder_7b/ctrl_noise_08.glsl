out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to generate fractal noise
float fractalNoise(vec2 p) {
    float total = 0.0;
    float frequency = 1.0;
    float amplitude = 1.0;
    float persistence = 0.5;
    float lacunarity = 2.0;

    for (int i = 0; i < 8; i++) {
        total += amplitude * noise(p * frequency);
        frequency *= lacunarity;
        amplitude *= persistence;
    }

    return total;
}

// Simple 2D noise function using Perlin noise
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);

    float n00 = hash(i);
    float n01 = hash(i + vec2(0.0, 1.0));
    float n10 = hash(i + vec2(1.0, 0.0));
    float n11 = hash(i + vec2(1.0, 1.0));

    return mix(mix(n00, n10, u.x), mix(n01, n11, u.x), u.y);
}

// Simple hash function to generate pseudo-random numbers
float hash(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x += iTime * 0.1; // Drift effect

    float scale = 10.0;
    float cloud = fractalNoise(uv * scale);

    // Adjust the color based on the cloud value
    vec3 color = vec3(cloud, cloud * 0.5, cloud * 0.3);
    color = clamp(color, 0.0, 1.0);

    fragColor = vec4(color, 1.0);
}