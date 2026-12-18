void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based pulsing factor
    float timeFactor = sin(iTime * 2.0) * 0.5 + 0.5;

    // Radius of the wormhole
    float radius = 0.2 * timeFactor;

    // Distance from the center
    float dist = length(uv - vec2(0.5));

    // Wormhole effect
    float wormhole = smoothstep(radius - 0.01, radius + 0.01, dist);

    // Color based on the wormhole effect
    vec3 color = mix(vec3(0.0, 0.0, 0.0), vec3(1.0, 0.5, 0.0), wormhole);

    // Output the final color
    fragColor = vec4(color, 1.0);
}