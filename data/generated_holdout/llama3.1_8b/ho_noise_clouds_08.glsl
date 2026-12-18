void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 center = vec2(0.5, 0.5);
    vec2 offset = vec2(sin(iTime), cos(iTime)) * 0.1;

    float noise = fbm(vec2(uv.x + offset.x, uv.y + offset.y));
    float cloud = smoothstep(0.5, 1.0, noise);

    vec3 col = vec3(0.5, 0.7, 1.0) * cloud;
    col += vec3(0.2, 0.3, 0.4) * (1.0 - cloud);

    fragColor = vec4(col, 1.0);
}

float fbm(vec2 p) {
    float f = 0.0;
    float amp = 1.0;
    for (int i = 0; i < 6; i++) {
        f += amp * sin(4.0 * p.x + iTime) * sin(4.0 * p.y + iTime);
        amp *= 0.5;
        p *= 2.0;
    }
    return f;
}