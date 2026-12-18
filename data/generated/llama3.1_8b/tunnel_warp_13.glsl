void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1; // adjust this value to change animation speed

    // Hyperspace tunnel parameters
    float tunnelRadius = 0.5;
    float tunnelDepth = 2.0;

    // Calculate distance from center of tunnel
    float d = length(uv - 0.5);

    // Calculate tunnel entrance and exit points
    float entrance = smoothstep(tunnelRadius, tunnelRadius + 0.1, d);
    float exit = smoothstep(tunnelRadius + 0.1, tunnelRadius + 0.2, d);

    // Calculate tunnel color based on distance and time
    vec3 col = vec3(
        sin((uv.x + t) * 10.0) * 0.5 + 0.5, // red
        sin((uv.y + t) * 5.0) * 0.5 + 0.5, // green
        sin((uv.x + uv.y + t) * 2.0) * 0.5 + 0.5 // blue
    );

    // Combine tunnel entrance and exit colors
    col = mix(col, vec3(0.0), entrance);
    col = mix(col, vec3(1.0), exit);

    // Add some distortion to the tunnel
    col = mix(col, vec3(0.5, 0.5, 0.5), sin((uv.x + t) * 10.0) * 0.5 + 0.5);

    // Output the final color
    fragColor = vec4(col, 1.0);
}