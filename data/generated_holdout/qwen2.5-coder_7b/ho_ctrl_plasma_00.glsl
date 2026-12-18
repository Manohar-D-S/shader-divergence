void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen

    // Time-based scaling factor
    float scale = 10.0 + sin(iTime * 2.0) * 5.0;

    // Compute the sine wave
    float sineWave = sin(uv.x * scale + uv.y * scale * 1.5 + iTime);

    // Compute the plasma effect
    float plasma = abs(sin(sineWave * 100.0)) * 0.5 + 0.5;

    // Compute the color
    vec3 color = vec3(plasma, plasma * 0.7, plasma * 0.5);

    // Output the final color
    fragColor = vec4(color, 1.0);
}