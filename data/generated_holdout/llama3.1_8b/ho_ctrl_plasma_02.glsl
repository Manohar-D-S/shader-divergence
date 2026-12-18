void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime * 0.1;
    float r = length(uv);
    float a = atan(uv.y, uv.x);

    float f = sin(r * 10.0 + t) * 0.5 + 0.5;
    float g = sin(r * 20.0 + t) * 0.5 + 0.5;
    float h = sin(r * 30.0 + t) * 0.5 + 0.5;

    vec3 col = vec3(
        sin(a * 10.0 + t) * 0.5 + 0.5,
        sin(a * 20.0 + t) * 0.5 + 0.5,
        sin(a * 30.0 + t) * 0.5 + 0.5
    );

    col = mix(col, vec3(f, g, h), 0.5);

    col = mix(col, vec3(1.0, 0.0, 0.0), step(0.0, f));
    col = mix(col, vec3(0.0, 1.0, 0.0), step(0.0, g));
    col = mix(col, vec3(0.0, 0.0, 1.0), step(0.0, h));

    col = mix(col, vec3(1.0, 1.0, 0.0), step(0.0, f) && step(0.0, g));
    col = mix(col, vec3(1.0, 0.0, 1.0), step(0.0, f) && step(0.0, h));
    col = mix(col, vec3(0.0, 1.0, 1.0), step(0.0, g) && step(0.0, h));

    col = mix(col, vec3(1.0, 1.0, 1.0), step(0.0, f) && step(0.0, g) && step(0.0, h));

    col = mix(col, vec3(0.0, 0.0, 0.0), step(0.0, f) && step(0.0, g) && step(0.0, h) && r > 0.9);

    col = mix(col, vec3(1.0, 1.0, 1.0), step(0.0, f) && step(0.0, g) && step(0.0, h) && r < 0.1);

    col = mix(col, vec3(1.0, 0.0, 0.0), step(0.0, f) && r < 0.1);
    col = mix(col, vec3(0.0, 1.0, 0.0), step(0.0, g) && r < 0.1);
    col = mix(col, vec3(0.0, 0.0, 1.0), step(0.0, h) && r < 0.1);

    col = mix(col, vec3(1.0, 1.0, 1.0), step(0.0, f) && step(0.0, g) && step(0.0, h) && r < 0.1);

    col = mix(col, vec3(0.0, 0.0, 0.0), step(0.0, f) && step(0.0, g) && step(0.0, h) && r > 0.9);

    fragColor = vec4(col, 1.0);
}