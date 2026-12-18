void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Ocean wave parameters
    float frequency = 10.0;
    float amplitude = 0.1;
    float speed = 1.0;

    // Calculate the wave height at each pixel
    float waveHeight = amplitude * sin(frequency * uv.x + speed * iTime);

    // Add some color variation based on the wave height
    color += vec3(0.5 + 0.5 * waveHeight, 0.0, 0.0);

    // Add some blue for the water
    color += vec3(0.0, 0.0, 1.0 - abs(waveHeight));

    // Apply a gradient to the water
    color *= vec3(1.0, 0.8, 0.6);

    // Output the final color
    fragColor = vec4(color, 1.0);
}