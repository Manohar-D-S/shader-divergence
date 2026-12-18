void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0, 0, 5);
    vec3 rd = normalize(vec3(uv, -1));

    float time = iTime * 0.5;
    mat4 rotX = mat4(
        1, 0, 0, 0,
        0, cos(time), -sin(time), 0,
        0, sin(time), cos(time), 0,
        0, 0, 0, 1
    );
    mat4 rotY = mat4(
        cos(time), 0, sin(time), 0,
        0, 1, 0, 0,
        -sin(time), 0, cos(time), 0,
        0, 0, 0, 1
    );
    rd = (rotX * rotY * vec4(rd, 0)).xyz;

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;
    for (int i = 0; i < 128; i++) {
        p = ro + rd * t;
        dist = length(p) - 1.0;
        if (abs(dist) < 0.001) break;
        t += dist * 0.5;
    }

    vec3 col = vec3(0);
    if (t < 100.0) {
        vec3 n = normalize(vec3(p) - vec3(0, 0, 1));
        vec3 lightDir = normalize(vec3(1, 1, 1));
        float diffuse = max(dot(n, lightDir), 0.0);
        col = vec3(1, 0.5, 0.2) * diffuse;

        // Soft shadowing
        float shadowDist = 0.0;
        for (int i = 0; i < 16; i++) {
            float shadowT = t + 0.01 * float(i);
            vec3 shadowP = ro + rd * shadowT;
            float shadowDist = length(shadowP) - 1.0;
            if (shadowDist < 0.001) {
                shadowDist = 0.0;
                break;
            }
        }
        col *= 1.0 - shadowDist * 0.5;
    }

    fragColor = vec4(col, 1.0);
}