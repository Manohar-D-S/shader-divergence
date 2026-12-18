void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Tunnel parameters
    float tunnelRadius = 0.5;
    float tunnelSpeed = 0.5;

    // Calculate tunnel position
    float tunnelX = sin(t + uv.x * 10.0) * tunnelRadius;
    float tunnelY = cos(t + uv.y * 10.0) * tunnelRadius;

    // Calculate distance from tunnel center
    float dist = length(vec2(tunnelX, tunnelY) - uv);

    // Color based on distance from tunnel center
    vec3 col = vec3(0.0);
    if (dist < tunnelRadius * 0.9) {
        col = vec3(1.0, 0.0, 0.0); // Red
    } else if (dist < tunnelRadius * 0.95) {
        col = vec3(1.0, 1.0, 0.0); // Yellow
    } else if (dist < tunnelRadius * 0.99) {
        col = vec3(0.0, 1.0, 0.0); // Green
    } else {
        col = vec3(0.0, 0.0, 1.0); // Blue
    }

    // Add some noise to the color
    col += 0.1 * sin(t + uv.x * 100.0 + uv.y * 100.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}