void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Map to [-1, 1] range

    // Time-based parameters
    float time = iTime * 0.5; // Adjust speed of effects

    // Smoke effect
    float smoke = sin(uv.x * 10.0 + time) * cos(uv.y * 10.0 + time) * 0.5 + 0.5;
    smoke = smoothstep(0.4, 0.6, smoke);

    // Ember effect
    float ember = sin(uv.x * 20.0 + time * 2.0) * cos(uv.y * 20.0 + time * 2.0) * 0.5 + 0.5;
    ember = smoothstep(0.4, 0.6, ember);

    // Combine effects
    vec3 color = vec3(ember, ember * 0.5, ember * 0.2); // Warm ember color
    color *= smoke; // Apply smoke effect

    // Add glow
    color += vec3(0.0, 0.0, 1.0) * smoothstep(0.9, 1.0, length(uv) * 2.0 - 1.0);

    // Output final color
    fragColor = vec4(color, 1.0);
}