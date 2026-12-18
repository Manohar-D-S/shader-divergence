void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based frequency and amplitude
    float t = iTime * 0.1;
    float freq = 10.0 + sin(t * 0.1) * 5.0;
    float amp = 0.5 + sin(t * 0.01) * 0.2;

    // Domain warping
    vec2 warp = vec2(
        sin(uv.x * freq + t) * 0.5 + 0.5,
        sin(uv.y * freq + t) * 0.5 + 0.5
    );

    // Cloud noise
    float noise = cloudNoise(warp, 6.0, 0.5, 0.5);

    // Marbling
    float marble = sin((warp.x + warp.y) * 10.0 + t) * 0.5 + 0.5;

    // Final color
    vec3 col = vec3(
        noise + marble * 0.5,
        noise + marble * 0.5,
        noise + marble * 0.5
    );

    // Output
    fragColor = vec4(col, 1.0);
}

// Cloud noise function
float cloudNoise(vec2 p, float octaves, float gain, float lacunarity)
{
    float freq = 1.0;
    float amp = 1.0;
    float noise = 0.0;

    for (int i = 0; i < octaves; i++) {
        noise += amp * sin(freq * p.x + t) * sin(freq * p.y + t);
        freq *= lacunarity;
        amp *= gain;
    }

    return noise;
}