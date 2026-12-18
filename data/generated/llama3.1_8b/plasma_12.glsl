void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and frequency
    float t = iTime * 0.1;
    float freq = 10.0;

    // Calculate the sine wave
    float sinWave = sin((uv.x + t) * freq) * 0.5 + 0.5;

    // Calculate the plasma effect
    float plasma = sinWave * sinWave * sin((uv.y + t) * freq * 2.0);

    // Output the final color
    fragColor = vec4(plasma, plasma, plasma, 1.0);
}