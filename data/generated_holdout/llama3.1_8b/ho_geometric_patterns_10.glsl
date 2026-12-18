void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = floor(uv * 10.0);
    vec2 q = fract(uv * 10.0);

    vec3 col = vec3(0.0);

    if (p.x % 2.0 == 0.0 && p.y % 2.0 == 0.0) {
        col = vec3(0.0);
    } else if (p.x % 2.0 == 0.0) {
        col = vec3(1.0);
    } else if (p.y % 2.0 == 0.0) {
        col = vec3(0.0);
    } else {
        col = vec3(1.0);
    }

    if (q.x < 0.5 && q.y < 0.5) {
        col = vec3(0.0);
    } else if (q.x < 0.5) {
        col = vec3(1.0);
    } else if (q.y < 0.5) {
        col = vec3(0.0);
    } else {
        col = vec3(1.0);
    }

    col = mix(col, vec3(0.0), sin(iTime * 10.0));

    fragColor = vec4(col, 1.0);
}