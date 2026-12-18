void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float t = iTime * 0.1;

    // Hyperspace tunnel parameters
    float radius = 0.5;
    float speed = 0.5;
    float frequency = 10.0;

    // Calculate distance from center
    float d = length(uv - 0.5);

    // Calculate color based on distance and time
    vec3 col = vec3(
        sin((d + t) * frequency) * 0.5 + 0.5,
        sin((d + t + 0.1) * frequency) * 0.5 + 0.5,
        sin((d + t + 0.2) * frequency) * 0.5 + 0.5
    );

    // Apply gradient effect
    col = mix(col, vec3(1.0), smoothstep(radius, radius + 0.1, d));

    // Apply speed effect
    col = mix(col, vec3(0.0), smoothstep(radius + 0.1, radius + 0.2, d));

    // Output final color
    fragColor = vec4(col, 1.0);
}