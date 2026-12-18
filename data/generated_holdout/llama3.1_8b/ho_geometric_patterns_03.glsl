void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    float t = iTime*0.1;

    float r = length(uv);
    float a = atan(uv.y, uv.x);

    float c = cos(a + t);
    float s = sin(a + t);

    float p = 0.0;
    for (int i = 0; i < 10; i++) {
        p += step(c, r);
        c = cos(a + t + i * 0.1);
        s = sin(a + t + i * 0.1);
    }

    vec3 col = vec3(p, 0.0, 0.0);
    col = mix(col, vec3(0.0, 0.0, 1.0), step(0.5, r));

    fragColor = vec4(col, 1.0);
}