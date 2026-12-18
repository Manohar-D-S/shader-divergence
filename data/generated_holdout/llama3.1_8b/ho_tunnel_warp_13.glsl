void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Hyperspace tunnel parameters
    float tunnelWidth = 0.2;
    float tunnelSpeed = 0.5;

    // Calculate the distance from the center of the tunnel
    float dist = length(uv - 0.5);

    // Calculate the color of the tunnel
    float col = smoothstep(tunnelWidth, 1.0, dist) * sin((uv.x + t) * 10.0);

    // Add some noise to the color to create a sense of movement
    col += sin((uv.y + t) * 5.0) * 0.1;

    // Add some color to the tunnel
    col *= 0.5 + sin(t) * 0.5;

    // Output the final color
    fragColor = vec4(col, col, col, 1.0);
}