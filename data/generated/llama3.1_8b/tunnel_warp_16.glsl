void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Calculate the tunnel's position and rotation
    float tunnelPos = sin(t) * 0.5 + 0.5;
    float tunnelRot = sin(t * 2.0) * 0.5 + 0.5;

    // Calculate the tunnel's color
    vec3 tunnelColor = vec3(
        sin(t * 0.1 + uv.x * 10.0) * 0.5 + 0.5,
        sin(t * 0.2 + uv.y * 10.0) * 0.5 + 0.5,
        sin(t * 0.3 + uv.x * 10.0 + uv.y * 10.0) * 0.5 + 0.5
    );

    // Calculate the neon glow effect
    vec3 glow = vec3(
        sin(t * 0.1 + uv.x * 10.0 + uv.y * 10.0) * 0.5 + 0.5,
        sin(t * 0.2 + uv.x * 10.0 + uv.y * 10.0) * 0.5 + 0.5,
        sin(t * 0.3 + uv.x * 10.0 + uv.y * 10.0) * 0.5 + 0.5
    );

    // Combine the tunnel's color and glow effect
    vec3 color = mix(tunnelColor, glow, 0.5 + sin(t * 0.5) * 0.5);

    // Apply a simple gradient effect to the tunnel's color
    color = mix(color, vec3(0.0), step(0.5, tunnelPos));
    color = mix(color, vec3(1.0), step(tunnelPos, 0.5));

    // Output the final color
    fragColor = vec4(color, 1.0);
}