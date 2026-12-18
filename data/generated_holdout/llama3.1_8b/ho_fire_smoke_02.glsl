void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = uv * 2.0 - 1.0;

    float y = 0.5 + sin(iTime * 0.1 + p.x * 10.0) * 0.1;
    float z = sin(iTime * 0.1 + p.y * 10.0) * 0.1;

    vec3 col = vec3(1.0, 0.0, 0.0);

    col += vec3(
        sin(y * 10.0 + iTime * 0.1),
        sin(z * 10.0 + iTime * 0.1),
        sin((y + z) * 10.0 + iTime * 0.1)
    ) * 0.5;

    col += vec3(
        sin(y * 20.0 + iTime * 0.1),
        sin(z * 20.0 + iTime * 0.1),
        sin((y + z) * 20.0 + iTime * 0.1)
    ) * 0.2;

    col += vec3(
        sin(y * 30.0 + iTime * 0.1),
        sin(z * 30.0 + iTime * 0.1),
        sin((y + z) * 30.0 + iTime * 0.1)
    ) * 0.1;

    col += vec3(
        sin(y * 40.0 + iTime * 0.1),
        sin(z * 40.0 + iTime * 0.1),
        sin((y + z) * 40.0 + iTime * 0.1)
    ) * 0.05;

    col = pow(col, vec3(2.2));

    fragColor = vec4(col, 1.0);
}