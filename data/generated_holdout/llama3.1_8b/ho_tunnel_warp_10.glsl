void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    uv.x *= iResolution.x / iResolution.y;

    vec2 center = vec2(0.5, 0.5);
    vec2 offset = vec2(cos(iTime), sin(iTime));
    vec2 pos = center + offset;

    float radius = length(uv - pos);
    float angle = atan(uv.y - pos.y, uv.x - pos.x);

    float r = radius * 0.5;
    float a = angle * 0.5;

    vec3 col = vec3(
        sin(r + a) * 0.5 + 0.5,
        sin(r + a + 3.14159) * 0.5 + 0.5,
        sin(r + a + 2.0944) * 0.5 + 0.5
    );

    fragColor = vec4(col, 1.0);
}