void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Glow effect
    float glow = 0.0;
    float glowRadius = 0.1;
    float glowIntensity = 0.5;
    for (float x = -glowRadius; x <= glowRadius; x += 0.01) {
        for (float y = -glowRadius; y <= glowRadius; y += 0.01) {
            vec2 offset = vec2(x, y);
            float dist = length(offset);
            if (dist < glowRadius) {
                glow += glowIntensity * exp(-dist * dist / (2.0 * glowRadius * glowRadius));
            }
        }
    }
    glow = clamp(glow, 0.0, 1.0);

    // Smoke effect
    float smoke = 0.0;
    float smokeRadius = 0.3;
    float smokeIntensity = 0.2;
    for (float x = -smokeRadius; x <= smokeRadius; x += 0.01) {
        for (float y = -smokeRadius; y <= smokeRadius; y += 0.01) {
            vec2 offset = vec2(x, y);
            float dist = length(offset);
            if (dist < smokeRadius) {
                smoke += smokeIntensity * exp(-dist * dist / (2.0 * smokeRadius * smokeRadius));
            }
        }
    }
    smoke = clamp(smoke, 0.0, 1.0);

    // Combine glow and smoke
    vec3 color = vec3(1.0, 0.5, 0.0) * glow + vec3(0.5, 0.5, 0.5) * smoke;

    // Add some ambient light
    color += vec3(0.1, 0.1, 0.1);

    // Final output
    fragColor = vec4(color, 1.0);
}