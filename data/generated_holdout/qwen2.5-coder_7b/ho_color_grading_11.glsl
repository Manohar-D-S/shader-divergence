void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Constants
    const float PI = 3.141592653589793;
    const float BLOOM_RADIUS = 0.02;
    const float BLOOM_STRENGTH = 0.5;
    const float COLOR_GRADE_STRENGTH = 0.5;

    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Convert to [-1, 1] range

    // Time-based animation
    float time = iTime * 0.5;

    // Color grading
    vec3 color = vec3(0.0);
    for (int i = 0; i < 3; i++) {
        float t = time + float(i) * 0.1;
        float f = fract(uv.x * cos(t) + uv.y * sin(t));
        color += vec3(f) * COLOR_GRADE_STRENGTH;
    }

    // Bloom effect
    vec3 bloom = vec3(0.0);
    for (float r = 0.0; r < BLOOM_RADIUS; r += 0.01) {
        vec2 offset = vec2(r * cos(time), r * sin(time));
        vec2 sampleUv = uv + offset / iResolution.xy;
        vec3 sampleColor = texture(iChannel0, sampleUv).rgb;
        bloom += sampleColor * exp(-r * r / (2.0 * BLOOM_RADIUS * BLOOM_RADIUS)) * BLOOM_STRENGTH;
    }

    // Combine color and bloom
    fragColor = vec4(color + bloom, 1.0);
}