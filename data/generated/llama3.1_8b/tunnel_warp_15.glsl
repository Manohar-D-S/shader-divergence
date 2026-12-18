void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float t = iTime;
    vec2 res = iResolution.xy;

    // Wormhole parameters
    float radius = 0.5;
    float pulseSpeed = 2.0;
    float pulseAmplitude = 0.2;

    // Calculate wormhole position and size
    float wormholeX = 0.5 + sin(t * pulseSpeed) * pulseAmplitude;
    float wormholeY = 0.5 + sin(t * pulseSpeed + 3.14) * pulseAmplitude;

    // Calculate distance from wormhole center
    float dist = length((uv - vec2(wormholeX, wormholeY)) / radius);

    // Color based on distance and time
    vec3 col = vec3(
        smoothstep(0.0, 0.1, dist),
        smoothstep(0.1, 0.2, dist),
        smoothstep(0.2, 0.3, dist)
    );

    // Add some noise to the color
    col += 0.1 * sin(dist * 10.0 + t * 2.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}