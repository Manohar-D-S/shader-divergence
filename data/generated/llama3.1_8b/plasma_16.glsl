void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset
    float t = iTime * 0.1;

    // Frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate the sine wave
    float wave = sin((uv.x + t) * freq) * amp;

    // Add some noise to the wave
    float noise = sin((uv.y + t) * 10.0) * 0.1;
    wave += noise;

    // Color the wave
    vec3 col = vec3(wave, wave, wave);

    // Output the final color
    fragColor = vec4(col, 1.0);
}