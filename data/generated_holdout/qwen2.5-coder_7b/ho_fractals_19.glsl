void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 0.5;
    float angle = time * 0.1;

    vec2 p = uv;
    for (int i = 0; i < 10; i++) {
        vec2 q = p;
        p = abs(p) * 2.0 - 1.0;
        p.x = cos(angle) * p.x + sin(angle) * p.y;
        p.y = -sin(angle) * p.x + cos(angle) * p.y;
        p *= scale;
        p += q;
    }

    float d = length(p);
    float c = smoothstep(0.0, 0.1, d);
    fragColor = vec4(vec3(c), 1.0);
}