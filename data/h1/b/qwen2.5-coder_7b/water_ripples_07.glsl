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

    // Create a gradient effect
    color = vec3(waveHeight * 0.5 + 0.5);

    // Add some noise for a more realistic effect
    float noise = fract(sin(mod(dot(uv, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
    color += noise * 0.1;

    // Set the output color
    fragColor = vec4(color, 1.0);
}