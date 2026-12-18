void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 0.05;

    // Calculate the glowing embers
    float ember = sin(uv.x * 10.0 + time) * cos(uv.y * 10.0 + time) * 0.5 + 0.5;
    ember = smoothstep(0.4, 0.6, ember);
    ember *= sin(time * 2.0) * 0.5 + 0.5;

    // Calculate the drifting smoke
    vec2 smokeUv = uv + vec2(sin(time + uv.x * 10.0), cos(time + uv.y * 10.0)) * scale;
    float smoke = sin(smokeUv.x * 10.0 + time) * cos(smokeUv.y * 10.0 + time) * 0.5 + 0.5;
    smoke = smoothstep(0.4, 0.6, smoke);
    smoke *= cos(time * 2.0) * 0.5 + 0.5;

    // Combine the embers and smoke
    float finalColor = ember + smoke;

    // Apply a glow effect
    finalColor = pow(finalColor, 1.0 / 2.2);

    // Set the output color
    fragColor = vec4(vec3(finalColor), 1.0);
}