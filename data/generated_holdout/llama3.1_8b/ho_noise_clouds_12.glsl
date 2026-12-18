void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for drifting clouds
    float t = iTime * 0.1;

    // FBMC parameters
    float lacunarity = 2.0;
    float gain = 0.5;
    float octaves = 6.0;

    // Calculate FBMC noise
    float fbmc = fbmcNoise(uv, t, lacunarity, gain, octaves);

    // Map FBMC noise to color
    vec3 col = vec3(fbmc);

    // Output final color
    fragColor = vec4(col, 1.0);
}

// FBMC noise function
float fbmcNoise(vec2 p, float t, float lacunarity, float gain, float octaves)
{
    float freq = 1.0;
    float amp = 1.0;
    float sum = 0.0;

    for (int i = 0; i < int(octaves); i++) {
        sum += amp * (sin(freq * (p.x + t) + sin(freq * (p.y + t))) + 1.0) / 2.0;
        freq *= lacunarity;
        amp *= gain;
    }

    return sum;
}