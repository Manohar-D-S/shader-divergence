void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float time = iTime * 0.1;

    // Fractal noise parameters
    float freq = 10.0;
    float amp = 0.5;
    float lacunarity = 2.0;
    float gain = 0.5;

    // Calculate fractal noise
    float noise = 0.0;
    for (int i = 0; i < 8; i++) {
        noise += snoise(vec3(uv * freq + time, 0.0));
        freq *= lacunarity;
        amp *= gain;
    }
    noise = (noise + 1.0) * 0.5; // Map to [0, 1] range

    // Cloud density calculation
    float density = smoothstep(0.2, 0.8, noise);

    // Cloud color calculation
    vec3 col = vec3(0.0);
    col += density * vec3(0.8, 0.9, 1.0); // Main cloud color
    col += (1.0 - density) * vec3(0.2, 0.3, 0.4); // Background color

    // Output final color
    fragColor = vec4(col, 1.0);
}