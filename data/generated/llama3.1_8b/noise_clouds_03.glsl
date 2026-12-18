void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = uv * 10.0;
    float t = iTime * 0.1;

    float noise = 0.0;
    for (int i = 0; i < 8; i++) {
        vec2 n = p + vec2(sin(p.x + t + i * 0.1), cos(p.y + t + i * 0.1));
        noise += sin(n.x * n.y) * 0.5;
    }

    vec3 col = vec3(noise);
    col = col * 0.5 + 0.5;
    col = pow(col, vec3(2.0));

    fragColor = vec4(col, 1.0);
}