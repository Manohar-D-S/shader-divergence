void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float angle = iTime * 0.1;
    float radius = length(uv);
    float theta = atan(uv.y, uv.x);

    vec2 p = vec2(
        radius * cos(theta + angle),
        radius * sin(theta + angle)
    );

    vec3 col = vec3(
        sin(p.x * 10.0 + iTime * 0.1),
        sin(p.y * 10.0 + iTime * 0.1),
        sin(p.x * 10.0 + p.y * 10.0 + iTime * 0.1)
    );

    col = pow(col, vec3(0.5));

    fragColor = vec4(col, 1.0);
}