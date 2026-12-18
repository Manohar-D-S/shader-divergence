void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent frequency and amplitude for cloud movement
    float time = iTime * 0.1;
    float freq = 10.0 + sin(time) * 5.0;
    float amp = 0.5 + sin(time * 0.1) * 0.2;

    // Fractal noise function
    float noise = fractalNoise(uv * freq, amp);

    // Cloud color based on noise value
    vec3 col = vec3(0.5 + noise * 0.5, 0.5 + noise * 0.5, 0.5 + noise * 0.5);

    // Add some depth to the clouds
    col = mix(col, vec3(0.2), step(noise, 0.5));

    // Add some gradient to the clouds
    col = mix(col, vec3(0.8), step(noise, 0.7));

    // Output the final color
    fragColor = vec4(col, 1.0);
}

// Fractal noise function
float fractalNoise(vec2 p, float amp)
{
    float freq = 1.0;
    float noise = 0.0;
    for (int i = 0; i < 6; i++)
    {
        noise += sin(freq * p.x + amp) * sin(freq * p.y + amp);
        freq *= 2.0;
    }
    return noise;
}