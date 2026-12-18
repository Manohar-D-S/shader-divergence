void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float time = iTime * 0.5; // Adjust the speed of the waves

    // Wave parameters
    float frequency = 10.0; // Frequency of the waves
    float amplitude = 0.05; // Amplitude of the waves

    // Calculate the height of the wave at the current pixel
    float waveHeight = amplitude * sin(uv.x * frequency + time) * sin(uv.y * frequency + time);

    // Create a color based on the wave height
    vec3 color = vec3(0.0, 0.2, 0.5) + waveHeight * vec3(0.5, 0.8, 1.0);

    // Slightly perturb the color to simulate water ripples
    color += vec3(0.0, 0.0, 0.1) * sin(uv.x * 100.0 + time) * sin(uv.y * 100.0 + time);

    // Output the final color
    fragColor = vec4(color, 1.0);
}