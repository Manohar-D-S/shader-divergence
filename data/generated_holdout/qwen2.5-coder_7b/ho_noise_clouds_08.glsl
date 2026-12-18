out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Simple 2D Perlin noise function
float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    vec2 u = f * f;
    float n = 0.0;
    n += u.x * (u.y * dot(vec2(12.9898, 78.233), i + vec2(0.0, 1.0))) + (1.0 - u.x) * (u.y * dot(vec2(12.9898, 78.233), i + vec2(1.0, 1.0)));
    n += u.x * (1.0 - u.y) * dot(vec2(12.9898, 78.233), i + vec2(0.0, 0.0)) + (1.0 - u.x) * (1.0 - u.y) * dot(vec2(12.9898, 78.233), i + vec2(1.0, 0.0));
    return n * 2.0 - 1.0;
}

// Fractal Brownian Motion (FBM) function
float fbm(vec2 p, int octaves) {
    float total = 0.0;
    float amplitude = 1.0;
    float frequency = 1.0;
    for (int i = 0; i < octaves; i++) {
        total += noise(p * frequency) * amplitude;
        frequency *= 2.0;
        amplitude *= 0.5;
    }
    return total;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip Y-axis

    // Drifting clouds effect
    float timeOffset = iTime * 0.2;
    uv.x += timeOffset;

    // Sky color
    vec3 skyColor = vec3(0.1, 0.2, 0.3);

    // Clouds using FBM
    float cloudDensity = fbm(uv * 10.0, 4);
    cloudDensity = smoothstep(0.0, 0.5, cloudDensity);

    // Combine sky and clouds
    vec3 finalColor = mix(skyColor, vec3(1.0, 1.0, 1.0), cloudDensity);

    fragColor = vec4(finalColor, 1.0);
}