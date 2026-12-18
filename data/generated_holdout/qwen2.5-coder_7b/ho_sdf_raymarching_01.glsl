void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0, 0, 5);
    vec3 rd = normalize(vec3(uv, -1));

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    for (int i = 0; i < 64; i++) {
        p = ro + rd * t;
        dist = length(p) - 1.0;
        if (dist < 0.01) break;
        t += dist * 0.5;
    }

    vec3 col = vec3(0);
    if (dist < 0.01) {
        vec3 n = normalize(p);
        vec3 lightDir = normalize(vec3(1, 1, -1));
        float diffuse = max(dot(n, lightDir), 0.0);
        col = vec3(1) * diffuse;

        // Soft shadowing
        vec3 shadowP = p + n * 0.01;
        float shadowDist = length(shadowP) - 1.0;
        float shadow = smoothstep(0.0, 0.01, shadowDist);
        col *= shadow;
    }

    fragColor = vec4(col, 1.0);
}