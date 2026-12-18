void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize the coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    // Time-based parameters
    float t = iTime * 0.5; // Adjust the speed of the tunnel

    // Create a tunnel effect
    float tunnel = sin(uv.x * 10.0 + t) * cos(uv.y * 10.0 + t) * 0.5 + 0.5;
    tunnel = smoothstep(0.4, 0.5, tunnel); // Smooth the tunnel edges

    // Neon glow effect
    vec3 neonColor = vec3(0.0, 1.0, 1.0); // Cyan neon
    float glow = smoothstep(0.4, 0.45, tunnel);
    neonColor *= glow * 2.0; // Increase the glow intensity

    // Background color
    vec3 backgroundColor = vec3(0.0, 0.0, 0.0); // Black background

    // Combine the tunnel and background
    vec3 finalColor = mix(backgroundColor, neonColor, tunnel);

    // Output the final color
    fragColor = vec4(finalColor, 1.0);
}