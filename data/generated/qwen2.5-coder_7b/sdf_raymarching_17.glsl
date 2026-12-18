// Raymarched Rotating Cube with Soft Shadows
// Shadertoy by Qwen (Alibaba Cloud)

// Main image function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    // Raymarch loop
    for (int i = 0; i < 128; i++) {
        p = ro + rd * t;
        dist = sdCube(p, vec3(1.0));
        if (dist < 0.01) break;
        t += dist;
    }

    vec3 col = vec3(0.0);
    if (dist < 0.01) {
        col = vec3(1.0, 0.5, 0.3);
        col *= 0.5 + 0.5 * sin(t * 10.0);
    }

    // Soft shadows
    vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
    float shadowDist = 0.0;
    for (float d = 0.01; d < 2.0; d += 0.01) {
        shadowDist += sdCube(ro + rd * d, vec3(1.0));
        if (shadowDist < d) break;
    }
    float shadow = smoothstep(0.0, 0.01, shadowDist - t);

    col *= shadow;

    fragColor = vec4(col, 1.0);
}

// Cube distance function
float sdCube(vec3 p, vec3 size) {
    vec3 d = abs(p) - size;
    return length(max(d, 0.0)) + min(max(d.x, max(d.y, d.z)), 0.0);
}