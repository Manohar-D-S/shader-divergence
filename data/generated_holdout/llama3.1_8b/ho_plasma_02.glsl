void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec2 center = vec2(0.0, 0.0);
    float radius = length(uv - center);
    float angle = atan(uv.y, uv.x);

    float t = iTime * 0.1;
    float r = radius * 0.5 + sin(angle + t) * 0.2;
    float a = angle + t;

    vec3 col = vec3(
        sin(r + a * 0.1) * 0.5 + 0.5,
        sin(r + a * 0.2) * 0.5 + 0.5,
        sin(r + a * 0.3) * 0.5 + 0.5
    );

    fragColor = vec4(col, 1.0);
}