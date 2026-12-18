void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);
    vec3 rayDir = normalize(vec3(uv - 0.5, 1.0));
    vec3 ray = rayOrigin;
    float t = 0.0;

    for (int i = 0; i < 64; i++) {
        vec3 pos = ray + rayDir * t;
        float dist = length(pos);
        if (dist > 10.0) {
            break;
        }

        if (pos.y < -0.1) {
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }

        if (dist < 0.1) {
            fragColor = vec4(1.0, 0.0, 0.0, 1.0);
            return;
        }

        t += 0.1;
    }

    fragColor = vec4(0.5, 0.5, 0.5, 1.0);
}