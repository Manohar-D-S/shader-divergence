void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Frequency and amplitude of the sine wave
    float freq = 10.0;
    float amp = 0.5;

    // Calculate the sine wave value
    float wave = sin((uv.x + time * freq) * 3.14159) * amp;

    // Add some noise to the wave
    float noise = sin((uv.y + time * 2.0) * 3.14159) * 0.1;

    // Combine the wave and noise
    wave += noise;

    // Map the wave value to a color
    vec3 col = vec3(wave);

    // Add some saturation to the color
    col = mix(vec3(0.5), col, 0.5 + 0.5 * sin(time * 2.0));

    // Output the final color
    fragColor = vec4(col, 1.0);
}