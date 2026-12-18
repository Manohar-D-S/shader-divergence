void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based sine wave parameters
    float time = iTime * 0.5; // Adjust the speed of the plasma effect

    // Sine wave calculations
    float sineWave = sin(uv.x * 10.0 + time) * 0.5 + 0.5;
    float sineWave2 = sin(uv.y * 10.0 + time) * 0.5 + 0.5;

    // Combine sine waves to create a plasma effect
    float plasma = sineWave * sineWave2;

    // Color based on the plasma value
    vec3 color = vec3(plasma, plasma * 0.7, plasma * 0.5);

    // Output the final color
    fragColor = vec4(color, 1.0);
}