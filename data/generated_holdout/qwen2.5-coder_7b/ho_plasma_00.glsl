void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Pulsing sine-wave effect
    float time = iTime * 0.5; // Adjust the speed of the pulsing effect
    float scale = 10.0; // Adjust the scale of the sine wave
    float frequency = 1.0; // Adjust the frequency of the sine wave

    // Calculate the sine wave
    float sineWave = sin(uv.x * scale + time * frequency) * 0.5 + 0.5;

    // Add a pulsing effect
    float pulse = sin(time * 2.0) * 0.5 + 0.5;
    sineWave *= pulse;

    // Assign the sine wave value to the color
    col = vec3(sineWave);

    // Output the color
    fragColor = vec4(col, 1.0);
}