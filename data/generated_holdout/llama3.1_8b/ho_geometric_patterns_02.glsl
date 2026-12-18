void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = floor(uv);
    vec2 f = fract(uv);

    vec3 col = vec3(0.0);

    if (p.x % 2.0 == 0.0) {
        if (p.y % 2.0 == 0.0) {
            col = vec3(0.2, 0.2, 0.2);
        } else {
            col = vec3(1.0, 1.0, 1.0);
        }
    } else {
        if (p.y % 2.0 == 0.0) {
            col = vec3(1.0, 1.0, 1.0);
        } else {
            col = vec3(0.2, 0.2, 0.2);
        }
    }

    col = mix(col, vec3(0.0), sin(iTime) * 0.5 + 0.5);

    fragColor = vec4(col, 1.0);
}