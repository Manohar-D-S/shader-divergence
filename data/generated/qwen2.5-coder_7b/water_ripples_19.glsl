void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Ocean wave parameters
    float frequency = 10.0;
    float amplitude = 0.1;
    float speed = 1.0;

    // Calculate the wave height at each pixel
    float waveHeight = amplitude * sin(uv.x * frequency + iTime * speed);

    // Add the wave height to the y-coordinate to create the wave effect
    uv.y += waveHeight;

    // Simple color gradient based on the y-coordinate
    col = vec3(uv.y, 1.0 - uv.y, 0.5 * uv.y);

    // Output the pixel color
    fragColor = vec4(col, 1.0);
}