void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize the coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen

    // Polar coordinates
    float angle = atan(uv.y, uv.x);
    float radius = length(uv);

    // Rotate the angle
    angle += iTime * 0.5; // Adjust the rotation speed

    // Convert back to Cartesian coordinates
    vec2 polarCoords = vec2(cos(angle) * radius, sin(angle) * radius);

    // Scale the polar coordinates to fit the screen
    polarCoords *= iResolution.xy * 0.5;

    // Apply a tunnel effect
    float tunnel = smoothstep(-0.1, 0.1, polarCoords.x) * smoothstep(-0.1, 0.1, polarCoords.y);
    tunnel = pow(tunnel, 2.0); // Increase the tunnel effect

    // Color based on the tunnel effect
    vec3 color = vec3(tunnel, tunnel * 0.5, tunnel * 0.2);

    // Output the final color
    fragColor = vec4(color, 1.0);
}