void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);
    vec3 rayDir = normalize(vec3(uv, 1.0));

    float t = 0.0;
    vec3 pos = rayOrigin;
    vec3 norm = vec3(0.0, 0.0, 0.0);

    for (int i = 0; i < 64; i++) {
        pos = rayOrigin + rayDir * t;
        float dist = length(pos - vec3(0.0, 0.0, 0.0)) - 1.0;
        if (dist < 0.001) {
            norm = normalize(pos - vec3(0.0, 0.0, 0.0));
            break;
        }

        if (dist > 0.1) {
            break;
        }

        t += dist;
    }

    vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
    float diffuse = max(0.0, dot(norm, lightDir));
    vec3 col = vec3(diffuse);

    fragColor = vec4(col, 1.0);
}