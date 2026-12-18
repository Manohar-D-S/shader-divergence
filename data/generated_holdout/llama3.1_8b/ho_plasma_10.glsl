void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float time = iTime * 0.1;

    float angle = atan(uv.y, uv.x);
    float radius = length(uv);

    float spiral = sin(radius * 10.0 + time) * 0.5 + 0.5;

    vec3 color = vec3(
        sin(angle + time * 0.1) * 0.5 + 0.5,
        sin(angle + time * 0.2) * 0.5 + 0.5,
        sin(angle + time * 0.3) * 0.5 + 0.5
    );

    color = mix(color, vec3(1.0), spiral);

    fragColor = vec4(color, 1.0);
}