void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize pixel coordinates to [0, 1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.2; // Adjust the speed of the plasma field

    // Create a radial effect
    float dist = length(uv - 0.5);
    float angle = atan(uv.y - 0.5, uv.x - 0.5);

    // Plasma effect
    float plasma = sin(angle * 10.0 + t) * cos(dist * 10.0 + t) * 0.5 + 0.5;

    // Color palette
    vec3 color = vec3(0.0);
    color.r = sin(plasma * 3.0 + t) * 0.5 + 0.5;
    color.g = cos(plasma * 2.0 + t) * 0.5 + 0.5;
    color.b = sin(plasma * 4.0 + t) * 0.5 + 0.5;

    // Neon effect
    color = mix(color, vec3(0.0), 1.0 - dist * 2.0); // Fade out at the edges
    color = pow(color, vec3(2.0)); // Increase contrast

    // Output the final color
    fragColor = vec4(color, 1.0);
}