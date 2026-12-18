void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    const int maxSteps = 128;
    const float stepSize = 0.05;
    const float shadowSoftness = 0.5;

    for (int i = 0; i < maxSteps; i++) {
        p = ro + rd * t;
        dist = length(p) - 1.0; // Cube with side length 2 centered at origin

        if (dist < stepSize) {
            break;
        }

        t += dist;
    }

    if (t < maxSteps) {
        vec3 normal = normalize(p);
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);

        // Soft shadows
        float shadow = 1.0;
        vec3 shadowDir = normalize(vec3(-1.0, -1.0, 1.0));
        float shadowDist = length(p - vec3(1.0, 1.0, 1.0));
        float shadowDiffuse = max(dot(normal, shadowDir), 0.0);
        shadow -= shadowDiffuse * shadowSoftness;

        fragColor = vec4(vec3(diffuse) * shadow, 1.0);
    } else {
        fragColor = vec4(0.0);
    }
}