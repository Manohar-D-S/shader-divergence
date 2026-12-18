void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Calculate flame shape
    float dist = length(uv - vec2(0.5));
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float shape = sin(angle * 10.0 + iTime * 0.1) * smoothstep(0.2, 0.5, dist);

    // Calculate flame color
    float intensity = sin(iTime * 0.1 + angle * 10.0);
    col += vec3(1.0, 0.5, 0.0) * intensity * shape;

    // Add some noise to the flame
    col += vec3(0.1, 0.1, 0.1) * sin(iTime * 0.01 + angle * 10.0) * shape;

    // Add some glow to the flame
    col += vec3(0.5, 0.2, 0.0) * smoothstep(0.7, 1.0, dist);

    // Output the final color
    fragColor = vec4(col, 1.0);
}