void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float time = iTime * 0.5;

    // Wave parameters
    float frequency = 10.0;
    float amplitude = 0.05;
    float speed = 1.0;

    // Calculate the wave height
    float waveHeight = amplitude * sin(uv.x * frequency + time * speed) * cos(uv.y * frequency + time * speed);

    // Create a color gradient based on the wave height
    vec3 color = vec3(waveHeight * 0.5 + 0.5, waveHeight * 0.5 + 0.5, waveHeight * 0.5 + 0.5);

    // Apply a slight blur to the edges
    float blur = smoothstep(0.0, 0.1, abs(uv.x - 0.5) + abs(uv.y - 0.5));
    color *= blur;

    // Output the final color
    fragColor = vec4(color, 1.0);
}