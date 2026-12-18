void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the UV coordinates at the origin

    float time = iTime * 0.5; // Adjust the speed of the waves

    // Wave parameters
    float amplitude = 0.1;
    float wavelength = 1.0;
    float frequency = 1.0 / wavelength;

    // Calculate the height of the wave at the current UV coordinates
    float waveHeight = amplitude * sin(uv.x * frequency - time) * sin(uv.y * frequency - time);

    // Create a color based on the wave height
    vec3 color = vec3(0.0, 0.0, 1.0) * (1.0 - waveHeight) + vec3(0.0, 1.0, 0.0) * waveHeight;

    // Apply a simple fog effect
    float fog = smoothstep(0.9, 1.0, length(uv));
    color = mix(color, vec3(0.1, 0.1, 0.1), fog);

    fragColor = vec4(color, 1.0);
}