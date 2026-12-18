void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Scale and offset the UV coordinates to create a repeating pattern
    uv *= 10.0;
    uv += iTime * 0.5;

    // Add some noise to create a more organic look
    float noise = fract(sin(mod(dot(uv, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);

    // Create a sine wave pattern to simulate the movement of the clouds
    float wave = sin(uv.x * 10.0 + uv.y * 5.0 + iTime * 2.0) * 0.5 + 0.5;

    // Combine the noise and wave to create the final color
    col = vec3(noise * wave);

    // Scale the color to make it more visible
    col *= 2.0;

    // Clamp the color to ensure it stays within the valid range
    col = clamp(col, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}