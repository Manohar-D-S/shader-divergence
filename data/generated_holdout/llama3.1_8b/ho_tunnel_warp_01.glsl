void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec2 center = vec2(0.0, 0.0);
    vec2 offset = vec2(sin(iTime), cos(iTime));
    vec2 pos = uv + center + offset;

    float r = length(pos);
    float a = atan(pos.y, pos.x);

    float t = iTime * 0.1;
    float w = sin(t + a * 10.0);
    float h = sin(t + a * 20.0);

    vec3 col = vec3(
        sin(r * 0.1 + w) * 0.5 + 0.5,
        sin(r * 0.2 + h) * 0.5 + 0.5,
        sin(r * 0.3 + w + h) * 0.5 + 0.5
    );

    fragColor = vec4(col, 1.0);
}