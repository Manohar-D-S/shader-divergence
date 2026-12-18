void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates to [-1, 1]
    vec2 uv = fragCoord / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Time-based parameters
    float time = iTime * 0.5; // Adjust speed of plumes
    float speed = 0.05; // Adjust speed of plumes

    // Calculate the distance from the center
    float dist = length(uv);

    // Create a radial gradient
    float radialGradient = smoothstep(0.5, 0.7, dist);

    // Calculate the height of the plume
    float plumeHeight = smoothstep(0.0, 1.0, uv.y + time * speed);

    // Combine the radial gradient and plume height
    float plume = radialGradient * plumeHeight;

    // Apply a color gradient
    vec3 color = mix(vec3(0.9, 0.8, 0.7), vec3(0.5, 0.4, 0.3), plume);

    // Set the final fragment color
    fragColor = vec4(color, 1.0);
}