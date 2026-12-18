void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based parameters
    float t = iTime * 0.5;

    // Glow effect
    float glow = 0.0;
    glow += sin(uv.x * 10.0 + t) * 0.1;
    glow += cos(uv.y * 10.0 - t) * 0.1;
    glow += sin(uv.x * 15.0 + t * 0.5) * 0.05;
    glow += cos(uv.y * 15.0 - t * 0.5) * 0.05;
    glow += sin(uv.x * 20.0 + t * 0.25) * 0.025;
    glow += cos(uv.y * 20.0 - t * 0.25) * 0.025;

    // Smoke effect
    float smoke = 0.0;
    smoke += sin(uv.x * 50.0 + t * 0.5) * 0.05;
    smoke += cos(uv.y * 50.0 - t * 0.5) * 0.05;
    smoke += sin(uv.x * 60.0 + t * 0.25) * 0.025;
    smoke += cos(uv.y * 60.0 - t * 0.25) * 0.025;

    // Combine glow and smoke
    float finalColor = glow + smoke;

    // Color mapping
    fragColor = vec4(vec3(finalColor), 1.0);
    fragColor.rgb = mix(vec3(1.0, 0.5, 0.0), vec3(1.0, 0.0, 0.0), finalColor);
    fragColor.rgb = pow(fragColor.rgb, vec3(1.0 / 2.2));
}