void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Ocean wave parameters
    float time = iTime * 0.5;
    float frequency = 10.0;
    float amplitude = 0.05;
    float speed = 1.0;

    // Calculate the height of the wave at each pixel
    float waveHeight = amplitude * sin(uv.x * frequency + time * speed) * cos(uv.y * frequency + time * speed);

    // Create a gradient effect
    col = vec3(waveHeight * 0.5 + 0.5);

    // Add some noise for a more realistic effect
    col += 0.1 * vec3(sin(uv.x * 100.0 + time * 2.0), cos(uv.y * 100.0 + time * 2.0), sin(uv.x * 100.0 + uv.y * 100.0 + time * 2.0));

    // Saturate the color to ensure it stays within the valid range
    col = clamp(col, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}