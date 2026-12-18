void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);
    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv*2.0-1.0, 1.0));
    float t = 0.0;
    float tmax = 100.0;

    for (int i = 0; i < 64; i++) {
        vec3 pos = ro + rd * t;
        float torus = length(pos.xz) - 1.0;
        if (torus < 0.0) {
            col = vec3(1.0);
            break;
        }
        t += torus * 0.1;
        if (t > tmax) {
            col = vec3(0.0);
            break;
        }
    }

    col *= 0.5 + 0.5 * sin(iTime);
    fragColor = vec4(col, 1.0);
}