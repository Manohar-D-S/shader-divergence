void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based parameters
    float t = iTime * 0.5;

    // Color palette
    vec3 baseColor = vec3(0.8, 0.4, 0.2); // Orange base color
    vec3 glowColor = vec3(1.0, 0.7, 0.3); // Yellow glow color
    vec3 smokeColor = vec3(0.1, 0.1, 0.1); // Dark smoke color

    // Distance field for the ember
    float d = length(uv) - 0.2 + sin(t * 2.0 + uv.x * 10.0) * 0.1;

    // Calculate the intensity of the ember
    float intensity = smoothstep(0.0, 0.05, d) * smoothstep(0.0, 0.1, d);

    // Calculate the color of the ember
    vec3 emberColor = baseColor * intensity + glowColor * pow(intensity, 2.0);

    // Calculate the color of the smoke
    vec3 smokeIntensity = smoothstep(0.2, 0.3, d) * smoothstep(0.3, 0.4, d);
    vec3 smoke = smokeColor * smokeIntensity;

    // Combine the ember and smoke colors
    vec3 finalColor = emberColor + smoke;

    // Add some ambient light
    finalColor += vec3(0.1, 0.1, 0.1);

    // Output the final color
    fragColor = vec4(finalColor, 1.0);
}