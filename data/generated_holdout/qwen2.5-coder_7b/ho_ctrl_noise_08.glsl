void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Constants
    const float PI = 3.141592653589793;
    const float TWO_PI = 2.0 * PI;
    const float INV_TWO_PI = 1.0 / TWO_PI;
    const float FBM_OCTAVES = 8.0;
    const float FBM_PERSISTENCE = 0.5;
    const float FBM_LACUNARITY = 2.0;
    const float CLOUD_COLOR = 0.8;
    const float SKY_COLOR = 0.6;

    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based offset
    float timeOffset = iTime * 0.1;

    // Scale factor for FBM
    float scale = 100.0;

    // Fractal Brownian Motion (FBM) function
    float fbm(vec2 p) {
        float sum = 0.0;
        float amp = 1.0;
        float freq = 1.0;
        for (int i = 0; i < int(FBM_OCTAVES); i++) {
            sum += amp * noise(p * freq + timeOffset);
            freq *= FBM_LACUNARITY;
            amp *= FBM_PERSISTENCE;
        }
        return sum;
    }

    // Simple noise function (using Perlin noise)
    float noise(vec2 p) {
        vec2 i = floor(p);
        vec2 f = fract(p);
        vec2 u = f * f * (3.0 - 2.0 * f);
        float n = i.x + i.y * 57.0;
        return mix(mix(mix(hash(n + 0.0), hash(n + 1.0), u.x), mix(hash(n + 57.0), hash(n + 58.0), u.x), u.y),
                   mix(mix(hash(n + 57.0), hash(n + 58.0), u.x), mix(hash(n + 114.0), hash(n + 115.0), u.x), u.y), u.x);
    }

    // Hash function
    float hash(float n) {
        return fract(sin(n) * 43758.5453123);
    }

    // Calculate FBM value
    float cloudValue = fbm(uv * scale);

    // Normalize cloud value
    cloudValue = (cloudValue + 1.0) * 0.5;

    // Calculate sky and cloud colors
    vec3 sky = vec3(SKY_COLOR);
    vec3 cloud = vec3(CLOUD_COLOR);

    // Blend sky and cloud colors
    vec3 color = mix(sky, cloud, cloudValue);

    // Output final color
    fragColor = vec4(color, 1.0);
}