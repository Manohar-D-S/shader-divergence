void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    float time = iTime * 10.0;
    float radius = 0.0;
    int sides = 6;
    float angle = 0.0;

    for (int i = 0; i < 10; i++) {
        radius = 0.5 + 0.1 * sin(time + i * 0.1);
        angle = i * 3.14159 / sides;
        vec2 p = vec2(cos(angle) * radius, sin(angle) * radius);
        vec2 cp = vec2(cos(angle + 3.14159 / sides) * radius, sin(angle + 3.14159 / sides) * radius);
        vec2 c = mix(p, cp, step(0.5, uv.x));
        float d = length(c - uv);
        if (d < radius) {
            fragColor = vec4(1.0, 1.0, 1.0, 1.0);
        } else {
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        }
    }
}