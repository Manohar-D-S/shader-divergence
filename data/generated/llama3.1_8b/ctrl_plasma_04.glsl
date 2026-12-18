void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset
    float t = iTime * 10.0;

    // Frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate sine wave
    float sinWave = sin(freq * uv.x + t) * amp;

    // Add some noise to create plasma effect
    float noise = sin(sinWave * 10.0 + t) * 0.1;

    // Color calculation
    vec3 col = vec3(sinWave + noise, sinWave + noise, sinWave + noise);

    // Output color
    fragColor = vec4(col, 1.0);
}