void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // FBM parameters
    float lacunarity = 2.0;
    float gain = 0.5;
    float octaves = 6.0;

    // FBM function
    float fbm(vec2 p)
    {
        float f = 0.0;
        float amp = 1.0;
        for (int i = 0; i < int(octaves); i++) {
            f += amp * sin(p.x * lacunarity + t) * sin(p.y * lacunarity + t);
            amp *= gain;
            p *= lacunarity;
        }
        return f;
    }

    // Cloud layers
    float cloud = 0.0;
    vec2 p = vec2(uv.x * 10.0, uv.y * 10.0);
    for (int i = 0; i < 10; i++) {
        cloud += fbm(p) * 0.1;
        p *= 2.0;
    }

    // Color
    vec3 col = vec3(cloud);

    // Output
    fragColor = vec4(col, 1.0);
}