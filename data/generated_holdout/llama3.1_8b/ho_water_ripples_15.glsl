void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time is used to animate the wave
    float time = iTime * 0.1;

    // Wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate the wave height at this point
    float waveHeight = sin((uv.x + time) * freq) * amp;

    // Add some noise to the wave to make it more interesting
    float noise = sin((uv.x + time) * 10.0 + uv.y * 10.0) * 0.1;

    // Combine the wave height and noise to get the final height
    float height = waveHeight + noise;

    // Color the wave based on its height
    vec3 col = vec3(0.0);
    if (height > 0.0)
    {
        col = vec3(0.1, 0.2, 0.3); // blue
    }
    else
    {
        col = vec3(0.8, 0.9, 1.0); // white
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}