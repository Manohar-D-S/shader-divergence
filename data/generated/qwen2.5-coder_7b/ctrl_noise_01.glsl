void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Constants
    const float PI = 3.141592653589793;
    const float TWO_PI = 2.0 * PI;
    const float INV_TWO_PI = 1.0 / TWO_PI;
    const float FBM_OCTAVES = 8.0;
    const float FBM_PERSISTENCE = 0.5;
    const float FBM_LACUNARITY = 2.0;
    const float CLOUD_DENSITY = 0.5;
    const float CLOUD_SMOOTHNESS = 0.5;

    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float time = iTime * 0.5;

    // Scale factor
    float scale = 100.0;

    // FBM function
    float fbm(vec2 p)
    {
        float sum = 0.0;
        float amp = 1.0;
        float freq = 1.0;

        for (float i = 0.0; i < FBM_OCTAVES; i++)
        {
            sum += amp * noise(p * freq);
            freq *= FBM_LACUNARITY;
            amp *= FBM_PERSISTENCE;
        }

        return sum;
    }

    // Perlin noise function
    float noise(vec2 p)
    {
        vec2 i = floor(p);
        vec2 f = fract(p);

        vec2 u = f * f * (3.0 - 2.0 * f);
        vec2 v = 1.0 - u;

        vec2 a = vec2(0.0, 0.0);
        vec2 b = vec2(1.0, 0.0);
        vec2 c = vec2(0.0, 1.0);
        vec2 d = vec2(1.0, 1.0);

        vec2 hash = fract(sin(dot(i, vec2(12.9898, 78.233))) * 43758.5453);
        vec2 u0 = mix(u, v, hash.x);
        vec2 u1 = mix(u, v, hash.y);
        vec2 v0 = mix(a, b, hash.x);
        vec2 v1 = mix(a, b, hash.y);

        return mix(mix(dot(u0, v0), dot(u0, v1), f.y), mix(dot(u1, v0), dot(u1, v1), f.y), f.x);
    }

    // Cloud density function
    float cloudDensity(vec2 p)
    {
        float density = fbm(p * scale) * CLOUD_DENSITY;
        density = smoothstep(0.0, 1.0, density);
        density = pow(density, CLOUD_SMOOTHNESS);
        return density;
    }

    // Main rendering
    vec3 color = vec3(0.0);
    vec2 p = uv * scale - time;

    float density = cloudDensity(p);
    color = vec3(density);

    // Output the color
    fragColor = vec4(color, 1.0);
}