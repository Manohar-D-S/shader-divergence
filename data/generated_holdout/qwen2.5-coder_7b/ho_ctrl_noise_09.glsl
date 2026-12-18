void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec3 color = vec3(0.0);

    for (int i = 0; i < 8; i++) {
        float layerScale = scale * pow(2.0, float(i));
        float layerTime = time * pow(2.0, float(i));
        vec2 layerUv = uv * layerScale + layerTime;

        // Perlin noise
        vec2 p = floor(layerUv);
        vec2 f = fract(layerUv);
        f = f * f * (3.0 - 2.0 * f);

        vec2 u = p + vec2(0.0, 1.0);
        vec2 v = p + vec2(1.0, 0.0);
        vec2 w = p + vec2(1.0, 1.0);

        float n00 = hash(p);
        float n01 = hash(u);
        float n10 = hash(v);
        float n11 = hash(w);

        float n = mix(mix(n00, n01, f.x), mix(n10, n11, f.x), f.y);

        // Softening
        n = smoothstep(0.0, 1.0, n);

        // Accumulate color
        color += n * vec3(1.0, 1.0, 1.0) * (1.0 / float(i + 1));
    }

    fragColor = vec4(color, 1.0);
}

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

float smoothstep(float edge0, float edge1, float x) {
    float t = clamp((x - edge0) / (edge1 - edge0), 0.0, 1.0);
    return t * t * (3.0 - 2.0 * t);
}