void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float t = iTime * 0.1;
    float freq = 10.0;
    float amp = 0.5;

    for (int i = 0; i < 10; i++) {
        float f = freq + i * 2.0;
        float a = amp + i * 0.1;
        col += sin((uv.x * f + t) * 3.14159) * sin((uv.y * f + t) * 3.14159) * a;
    }

    col = pow(col, vec3(1.0 / 2.2));
    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}