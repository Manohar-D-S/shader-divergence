void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Calculate wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.1;

    // Calculate wave offset
    float waveOffset = sin((uv.x + t) * freq) * amp;

    // Calculate wave height
    float waveHeight = sin((uv.y + t) * freq) * amp;

    // Combine wave offset and height to create wave pattern
    vec2 wave = vec2(waveOffset, waveHeight);

    // Add some noise to create ripples
    float noise = sin((uv.x + t) * 10.0 + iTime * 0.01) * 0.1;
    wave += vec2(noise, noise);

    // Map wave to color
    vec3 col = vec3((wave.x + 1.0) * 0.5, (wave.y + 1.0) * 0.5, 1.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}