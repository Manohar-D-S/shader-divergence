void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Pulsing sine-wave plasma field
    float time = iTime * 0.5; // Adjust the speed of the pulsing
    float scale = 10.0; // Adjust the scale of the sine wave
    float frequency = 10.0; // Adjust the frequency of the sine wave

    // Calculate the sine wave value
    float sineValue = sin(uv.x * scale + time * frequency) * 0.5 + 0.5;

    // Add some color based on the sine wave value
    color.r = sineValue * 0.5 + 0.5;
    color.g = sineValue * 0.5 + 0.5;
    color.b = sineValue * 0.5 + 0.5;

    // Apply a pulsing effect
    color *= sin(time * 2.0) * 0.5 + 0.5;

    // Output the color
    fragColor = vec4(color, 1.0);
}