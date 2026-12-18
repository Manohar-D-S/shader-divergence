void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime * 0.1;
    vec2 res = iResolution.xy;

    // FBM parameters
    float lacunarity = 2.0;
    float gain = 0.5;
    float octaves = 6.0;

    // FBM function
    float fbm(vec2 p)
    {
        float f = 0.0;
        float amp = 1.0;
        for (int i = 0; i < int(octaves); i++)
        {
            f += amp * sin(p.x * lacunarity + t) * sin(p.y * lacunarity + t);
            amp *= gain;
            p *= lacunarity;
        }
        return f;
    }

    // Cloud layer function
    float cloud(vec2 p)
    {
        p *= 10.0;
        float f = fbm(p);
        return f * 0.5 + 0.5;
    }

    // Generate cloud layers
    float cloudLayer1 = cloud(uv * 2.0);
    float cloudLayer2 = cloud(uv * 2.0 + vec2(0.1, 0.1));
    float cloudLayer3 = cloud(uv * 2.0 + vec2(0.2, 0.2));

    // Combine cloud layers
    float cloudLayer = (cloudLayer1 + cloudLayer2 + cloudLayer3) / 3.0;

    // Output color
    fragColor = vec4(cloudLayer, 1.0);
}