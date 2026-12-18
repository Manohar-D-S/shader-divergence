void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    float f = 0.0;
    for (int i = -4; i <= 4; i++) {
        for (int j = -4; j <= 4; j++) {
            vec2 p = uv + vec2(i, j);
            f += sin(p.x * 10.0 + iTime * 0.1) * sin(p.y * 10.0 + iTime * 0.1);
        }
    }

    f = pow(f, 2.0);
    col = vec3(f);

    vec2 uv2 = uv;
    uv2 *= 1.0 + sin(iTime * 0.1) * 0.1;
    col += vec3(sin(uv2.x * 10.0 + iTime * 0.1) * sin(uv2.y * 10.0 + iTime * 0.1));

    col = pow(col, 1.0 / 2.0);
    col = col * 1.2;

    col = mix(col, vec3(1.0), smoothstep(0.0, 0.1, f));

    fragColor = vec4(col, 1.0);
}