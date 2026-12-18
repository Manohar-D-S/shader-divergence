out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Color grading function
vec3 colorGrade(vec3 color) {
    // Simple color grading curve
    color = pow(color, vec3(1.0 / 2.2));
    color = clamp(color, 0.0, 1.0);
    return color;
}

// Bloom-like glow function
vec3 bloom(vec3 color, float glowIntensity) {
    vec3 glow = vec3(0.0);
    float glowRadius = 0.01;
    for (float x = -glowRadius; x <= glowRadius; x += 0.005) {
        for (float y = -glowRadius; y <= glowRadius; y += 0.005) {
            vec2 offset = vec2(x, y) * iResolution.xy / iResolution.y;
            vec3 neighborColor = texture2D(iChannel0, fragCoord.xy / iResolution.xy + offset).rgb;
            glow += neighborColor * exp(-dot(offset, offset) / (2.0 * glowRadius * glowRadius));
        }
    }
    glow /= glowRadius * glowRadius * 4.0;
    return color + glow * glowIntensity;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Create a simple animated pattern
    vec3 color = vec3(0.0);
    color.r = sin(uv.x * 10.0 + t) * 0.5 + 0.5;
    color.g = cos(uv.y * 10.0 + t) * 0.5 + 0.5;
    color.b = sin(uv.x * 10.0 + uv.y * 10.0 + t) * 0.5 + 0.5;

    // Apply color grading
    color = colorGrade(color);

    // Apply bloom-like glow
    float glowIntensity = 0.5;
    color = bloom(color, glowIntensity);

    // Output the final color
    fragColor = vec4(color, 1.0);
}