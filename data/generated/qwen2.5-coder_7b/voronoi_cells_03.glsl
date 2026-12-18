// Shadertoy fragment shader for moving Worley noise cells

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Resolution and time
    vec2 iResolution = vec2(800.0, 600.0);
    float iTime = iGlobalTime;

    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;

    // Scale and offset for Worley noise
    float scale = 100.0;
    vec2 offset = vec2(0.0);

    // Time-based offset
    offset.x += sin(iTime * 0.5) * 50.0;
    offset.y += cos(iTime * 0.5) * 50.0;

    // Scale and offset the UV coordinates
    vec2 scaledUv = uv * scale + offset;

    // Worley noise function
    float worley(vec2 p) {
        vec2 i = floor(p);
        vec2 f = fract(p);
        float res = 1.0;

        for (int j = -1; j <= 1; j++) {
            for (int k = -1; k <= 1; k++) {
                vec2 neighbor = vec2(j, k);
                vec2 point = neighbor + noise(i + neighbor);
                vec2 diff = point - f;
                float dist = length(diff);
                res = min(res, dist);
            }
        }

        return res;
    }

    // Simple noise function (Perlin noise)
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
        return fract(sin(n) * 43758.5453);
    }

    // Calculate Worley noise
    float noiseValue = worley(scaledUv);

    // Color based on noise value
    vec3 color = vec3(noiseValue, noiseValue * 0.5, noiseValue * 0.25);

    // Output the final color
    fragColor = vec4(color, 1.0);
}