void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Cloud noise parameters
    float scale = 10.0;
    float octaves = 6;
    float lacunarity = 2.0;
    float gain = 0.5;

    // Domain warping parameters
    float warpScale = 10.0;
    float warpSpeed = 0.1;

    // Cloud noise function
    float cloudNoise(vec2 p)
    {
        float noise = 0.0;
        for (int i = 0; i < octaves; i++)
        {
            noise += pow(2.0, -float(i)) * sin((p.x * scale + t * warpSpeed) * 12.9898 + p.y * scale + t * warpSpeed);
        }
        return noise * gain;
    }

    // Domain warping function
    vec2 warp(vec2 p)
    {
        return p + sin((p.x * warpScale + t * warpSpeed) * 12.9898 + p.y * warpScale + t * warpSpeed) * 0.1;
    }

    // Marble noise
    float marbleNoise(vec2 p)
    {
        vec2 q = floor(p);
        vec2 f = fract(p);
        float noise = 0.0;
        for (int i = -1; i <= 1; i++)
        {
            for (int j = -1; j <= 1; j++)
            {
                noise += cloudNoise(q + vec2(i, j));
            }
        }
        return noise * 0.1;
    }

    // Final output
    fragColor = vec4(marbleNoise(warp(uv)), marbleNoise(warp(uv + vec2(0.5, 0.5))), marbleNoise(warp(uv + vec2(0.25, 0.75))), 1.0);
}