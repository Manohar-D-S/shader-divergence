void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = vec2(0.0);

    // Domain warping
    p.x = uv.x + sin(iTime * 10.0 + uv.y * 10.0) * 0.1;
    p.y = uv.y + sin(iTime * 20.0 + uv.x * 10.0) * 0.1;

    // Cloud noise
    float noise = 0.0;
    for (int i = 0; i < 16; i++) {
        vec2 q = p + vec2(sin(iTime * 2.0 + i * 0.1), cos(iTime * 3.0 + i * 0.1));
        float d = length(q);
        noise += sin(q.x * 10.0 + q.y * 20.0) * (1.0 - smoothstep(0.0, 1.0, d));
    }

    // Marbling
    float marbling = 0.0;
    for (int i = 0; i < 16; i++) {
        vec2 q = p + vec2(sin(iTime * 4.0 + i * 0.1), cos(iTime * 5.0 + i * 0.1));
        float d = length(q);
        marbling += sin(q.x * 10.0 + q.y * 20.0) * (1.0 - smoothstep(0.0, 1.0, d));
    }

    // Combine
    noise = noise * 0.5 + marbling * 0.3;
    noise = noise * 0.5 + 0.5;

    // Output
    fragColor = vec4(vec3(noise), 1.0);
}