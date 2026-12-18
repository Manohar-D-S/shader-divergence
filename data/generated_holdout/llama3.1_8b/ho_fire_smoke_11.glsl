void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Ember parameters
    float emberSize = 0.1;
    float emberSpeed = 0.1;
    float emberIntensity = 1.0;

    // Smoke parameters
    float smokeSpeed = 0.05;
    float smokeIntensity = 0.5;

    // Calculate ember position
    vec2 emberPos = vec2(
        sin(time + uv.x * 10.0) * emberSize,
        cos(time + uv.y * 10.0) * emberSize
    );

    // Calculate smoke position
    vec2 smokePos = vec2(
        sin(time + uv.x * 5.0) * emberSize,
        cos(time + uv.y * 5.0) * emberSize
    );

    // Calculate ember color
    vec3 emberColor = vec3(
        sin(time + uv.x * 10.0) * emberIntensity,
        cos(time + uv.y * 10.0) * emberIntensity,
        1.0
    );

    // Calculate smoke color
    vec3 smokeColor = vec3(
        sin(time + uv.x * 5.0) * smokeIntensity,
        cos(time + uv.y * 5.0) * smokeIntensity,
        1.0
    );

    // Draw ember
    vec3 col = vec3(0.0);
    col += emberColor * smoothstep(emberPos.x - emberSize, emberPos.x, uv.x) * smoothstep(emberPos.y - emberSize, emberPos.y, uv.y);

    // Draw smoke
    col += smokeColor * smoothstep(smokePos.x - emberSize, smokePos.x, uv.x) * smoothstep(smokePos.y - emberSize, smokePos.y, uv.y);

    // Output color
    fragColor = vec4(col, 1.0);
}