// GLSL shader for shifting Worley noise cells
// by Qwen, created for Shadertoy

// Worley noise function
float worley(vec2 p, float freq) {
    vec2 i = floor(p * freq);
    vec2 f = fract(p * freq);
    vec2 r = vec2(0.0);
    float d = 1.0;
    for (int j = -1; j <= 1; j++) {
        for (int k = -1; k <= 1; k++) {
            vec2 g = vec2(float(j), float(k));
            vec2 o = vec2(0.5) - fract(sqrt(i + g));
            vec2 v = o - f;
            float dist = length(v);
            if (dist < d) {
                d = dist;
                r = o;
            }
        }
    }
    return d;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float freq = 10.0 + sin(iTime * 0.5) * 5.0;
    float noise = worley(uv * freq, freq);

    float timeOffset = sin(iTime * 0.5) * 0.5 + 0.5;
    float shift = timeOffset * 0.5;
    uv.x += shift;

    float color = smoothstep(0.0, 0.1, noise) * 0.5 + 0.5;

    fragColor = vec4(vec3(color), 1.0);
}