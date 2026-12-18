void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and scale
    float t = iTime * 0.1;
    float scale = 0.5;

    // FBM parameters
    float lacunarity = 2.0;
    float gain = 0.5;

    // FBM function
    float fbm(vec2 p)
    {
        float f = 0.0;
        float a = 0.0;
        for (int i = 0; i < 6; i++) {
            f += a * sin(lacunarity * p.x + t);
            a *= gain;
            p *= 2.0;
        }
        return f;
    }

    // Cloud layers
    float cloud = 0.0;
    for (int i = 0; i < 8; i++) {
        vec2 p = uv * scale + vec2(sin(t + i * 0.1), cos(t + i * 0.1));
        cloud += fbm(p) * 0.1;
        scale *= 0.9;
    }

    // Output
    fragColor = vec4(clamp(cloud + 0.5, 0.0, 1.0), 1.0);
}