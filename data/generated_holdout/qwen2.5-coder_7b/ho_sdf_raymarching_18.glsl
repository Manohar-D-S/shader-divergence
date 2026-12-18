// GLSL Raymarched Torus Shader for Shadertoy
// by Qwen (Alibaba Cloud)

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float d = 100.0;
    vec3 p = vec3(0.0);

    for (int i = 0; i < 64; i++) {
        p = ro + rd * t;
        float d1 = length(p) - 1.0; // Torus radius
        float d2 = length(p.xz) - 0.5; // Torus tube radius
        d = min(d1, d2);
        if (d < 0.01) break;
        t += d;
    }

    if (d < 0.01) {
        vec3 n = normalize(p);
        vec3 col = vec3(0.5) + 0.5 * cos(vec3(0.0, 2.0, 4.0) + n * 10.0);
        fragColor = vec4(col, 1.0);
    } else {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}