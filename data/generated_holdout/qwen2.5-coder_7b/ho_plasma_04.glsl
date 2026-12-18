void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Pulsing sine-wave plasma effect
    float time = iTime * 0.5; // Adjust the speed of the pulsing effect
    float scale = 10.0; // Adjust the scale of the sine waves
    float intensity = 0.5; // Adjust the intensity of the plasma effect

    // Generate the plasma effect
    for (int i = 0; i < 10; i++) {
        float angle = float(i) * 3.141592653589793 / 10.0;
        float sineWave = sin(uv.x * scale + angle * time) * sin(uv.y * scale + angle * time);
        color += vec3(sineWave) * intensity;
    }

    // Normalize the color
    color = clamp(color, 0.0, 1.0);

    // Output the color
    fragColor = vec4(color, 1.0);
}