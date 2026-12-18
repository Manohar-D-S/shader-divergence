void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and frequency
    float t = iTime * 0.1;
    float freq = 10.0;

    // Calculate the sine wave
    float wave = sin((uv.x + t) * freq) * 0.5 + 0.5;

    // Add some noise to the wave
    wave += sin((uv.y + t) * freq * 2.0) * 0.1;

    // Color the wave
    vec3 col = vec3(wave, wave, wave);

    // Output the final color
    fragColor = vec4(col, 1.0);
}