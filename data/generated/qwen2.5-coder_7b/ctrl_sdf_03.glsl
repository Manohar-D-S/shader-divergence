void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 10.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float d = 0.0;
    float minDist = 1000.0;

    for (int i = 0; i < 64; i++) {
        vec3 p = ro + rd * t;
        d = length(p) - 1.0;
        minDist = min(minDist, d);
        t += d * 0.5;
        if (d < 0.01) break;
    }

    if (minDist < 0.01) {
        vec3 p = ro + rd * t;
        vec3 n = normalize(p);
        vec3 col = vec3(1.0, 0.0, 0.0);
        col *= 0.5 + 0.5 * sin(iTime + p.x * 10.0) * sin(iTime + p.y * 10.0) * sin(iTime + p.z * 10.0);
        fragColor = vec4(col, 1.0);
    } else {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}