void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = floor(uv*16.0);
    vec2 f = fract(uv*16.0);

    float n = 0.0;
    for (int x = -1; x <= 1; x++) {
        for (int y = -1; y <= 1; y++) {
            vec2 q = p + vec2(x, y);
            n += step(0.0, sin(q.x*6.2831 + sin(q.y*6.2831 + iTime*0.1)));
        }
    }

    vec3 col = vec3(n);
    col = mix(col, vec3(0.0), smoothstep(0.5, 0.6, f.x));
    col = mix(col, vec3(0.0), smoothstep(0.5, 0.6, f.y));

    fragColor = vec4(col, 1.0);
}