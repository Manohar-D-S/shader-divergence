void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset for animation
    float t = iTime * 0.1;

    // Calculate the tunnel's position and rotation
    float r = sin(t);
    float x = r * 2.0;
    float y = r * 0.5;

    // Calculate the tunnel's color
    vec3 col = vec3(1.0, 0.5, 0.2);

    // Calculate the light's position and intensity
    vec3 lightPos = vec3(x, y, 0.0);
    float lightIntensity = 1.0;

    // Calculate the final color
    vec3 finalCol = col * lightIntensity * (1.0 - smoothstep(0.0, 0.1, length(uv - lightPos)));

    // Output the final color
    fragColor = vec4(finalCol, 1.0);
}