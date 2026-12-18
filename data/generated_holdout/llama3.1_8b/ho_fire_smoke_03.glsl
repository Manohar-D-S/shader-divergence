void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;

    // Ember position and size
    vec2 emberPos = vec2(sin(iTime), cos(iTime)) * 0.5;
    float emberSize = 0.1 + sin(iTime * 0.1) * 0.05;

    // Smoke position and size
    vec2 smokePos = vec2(sin(iTime * 0.5), cos(iTime * 0.5)) * 0.7;
    float smokeSize = 0.2 + sin(iTime * 0.2) * 0.1;

    // Distance from ember to current pixel
    float distToEmber = length(uv - emberPos);

    // Distance from smoke to current pixel
    float distToSmoke = length(uv - smokePos);

    // Ember color
    vec3 emberColor = vec3(1.0, 0.5, 0.2) * smoothstep(emberSize, emberSize + 0.01, distToEmber);

    // Smoke color
    vec3 smokeColor = vec3(0.5, 0.5, 1.0) * smoothstep(smokeSize, smokeSize + 0.01, distToSmoke);

    // Combine ember and smoke colors
    vec3 color = emberColor + smokeColor;

    // Add some glow effect
    color += vec3(0.1, 0.1, 0.1) * smoothstep(0.1, 0.2, distToEmber);

    // Output color
    fragColor = vec4(color, 1.0);
}