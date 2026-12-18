void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Tunnel parameters
    float tunnelRadius = 0.5;
    float tunnelSpeed = 0.5;

    // Calculate tunnel position and rotation
    float tunnelX = sin(t + uv.x * 10.0) * tunnelRadius;
    float tunnelY = cos(t + uv.x * 10.0) * tunnelRadius;
    float tunnelAngle = sin(t + uv.y * 10.0) * 0.1;

    // Calculate distance from tunnel center
    float distance = length(vec2(tunnelX, tunnelY) - uv);

    // Color based on distance and time
    vec3 color = mix(vec3(0.0), vec3(1.0), smoothstep(0.0, 0.1, distance));
    color = mix(color, vec3(0.0, 1.0, 0.0), smoothstep(0.0, 0.2, distance));
    color = mix(color, vec3(1.0, 0.0, 0.0), smoothstep(0.0, 0.3, distance));

    // Add some noise to the color
    color += 0.1 * sin(t + uv.x * 10.0 + uv.y * 10.0);

    // Output the final color
    fragColor = vec4(color, 1.0);
}