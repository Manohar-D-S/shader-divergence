void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 color = vec3(0.0);
    float t = iTime * 0.5;

    for (int i = 0; i < 10; i++) {
        vec2 p = uv + vec2(sin(t + float(i) * 0.5), cos(t + float(i) * 0.5)) * 0.5;
        float d = length(p) - 0.5;
        color += vec3(1.0 - smoothstep(0.0, 0.1, d));
    }

    color = pow(color, vec3(1.0 / 2.2));
    fragColor = vec4(color, 1.0);
}