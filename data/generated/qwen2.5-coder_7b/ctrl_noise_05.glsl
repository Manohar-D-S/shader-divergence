// Shadertoy-style GLSL shader for soft FBM cloud layers
// Inputs: iTime (float), iResolution (vec2)

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based parameters
    float time = iTime * 0.5;

    // FBM parameters
    float frequency = 1.0;
    float amplitude = 1.0;
    float lacunarity = 2.0;
    float persistence = 0.5;
    int octaves = 8;

    // FBM function
    float fbm(vec2 p)
    {
        float sum = 0.0;
        float amp = amplitude;
        float freq = frequency;

        for (int i = 0; i < octaves; i++)
        {
            sum += amp * noise(p * freq);
            freq *= lacunarity;
            amp *= persistence;
        }

        return sum;
    }

    // Noise function (simple Perlin noise)
    float noise(vec2 p)
    {
        vec2 i = floor(p);
        vec2 f = fract(p);
        f = f * f * (3.0 - 2.0 * f);

        vec2 u = i + vec2(0.0, 1.0);
        vec2 v = i + vec2(1.0, 0.0);
        vec2 w = i + vec2(1.0, 1.0);

        float a = dot(grad(u), f);
        float b = dot(grad(v), f - vec2(1.0, 0.0));
        float c = dot(grad(w), f - vec2(1.0, 1.0));
        float d = dot(grad(i), f - vec2(0.0, 1.0));

        return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
    }

    // Gradient function
    vec2 grad(vec2 p)
    {
        float h = 0.0001;
        return vec2(
            noise(p + vec2(h, 0.0)) - noise(p - vec2(h, 0.0)),
            noise(p + vec2(0.0, h)) - noise(p - vec2(0.0, h))
        ) / (2.0 * h);
    }

    // Calculate FBM value
    float cloud = fbm(uv * 10.0 + time);

    // Soften the edges
    cloud = smoothstep(0.0, 1.0, cloud);

    // Color the cloud
    vec3 color = vec3(cloud, cloud * 0.5, cloud * 0.2);

    // Output the final color
    fragColor = vec4(color, 1.0);
}