void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Resolution
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the UV coordinates at the origin

    // Time
    float time = iTime * 0.5; // Adjust the speed of the waves

    // Wave parameters
    float frequency = 10.0; // Number of waves per unit length
    float amplitude = 0.05; // Height of the waves
    float speed = 1.0; // Speed of the waves

    // Calculate the height of the wave at the current UV coordinates
    float waveHeight = amplitude * sin(frequency * uv.x + time * speed) * sin(frequency * uv.y + time * speed);

    // Calculate the color based on the wave height
    vec3 color = vec3(0.0, 0.0, 1.0) * (1.0 - waveHeight); // Blue color for the water

    // Output the final color
    fragColor = vec4(color, 1.0);
}