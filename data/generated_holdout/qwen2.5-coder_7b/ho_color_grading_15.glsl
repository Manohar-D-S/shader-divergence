void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Color grading
    vec3 color = vec3(0.0);
    float intensity = 1.0;

    // Animated color grading pattern
    for (int i = 0; i < 10; i++) {
        float angle = float(i) * 0.314159 * 2.0;
        float radius = float(i) * 0.05 + sin(time + angle) * 0.05;
        vec2 offset = vec2(cos(angle), sin(angle)) * radius;
        vec2 p = uv + offset;
        float dist = length(p);
        float pulse = sin(dist * 10.0 - time * 2.0) * 0.5 + 0.5;
        color += vec3(pulse) * (1.0 - dist) * 0.5;
        intensity += pulse * 0.1;
    }

    color /= intensity;

    // Bloom effect
    vec3 bloom = vec3(0.0);
    for (int i = 0; i < 5; i++) {
        float radius = float(i) * 0.02;
        vec2 offset = vec2(cos(time + float(i) * 0.2), sin(time + float(i) * 0.2)) * radius;
        vec2 p = uv + offset;
        float dist = length(p);
        float bloomIntensity = 1.0 - dist;
        bloom += color * bloomIntensity * bloomIntensity * 0.5;
    }

    // Final color
    fragColor = vec4(color + bloom, 1.0);
}