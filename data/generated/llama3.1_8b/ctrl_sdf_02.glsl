void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec3 col = vec3(0.0);

    // raymarch settings
    const float marchSteps = 64.0;
    const float marchDepth = 10.0;
    const float marchFade = 0.1;

    // raymarch
    for (float i = 0.0; i < marchSteps; i++) {
        // calculate ray direction
        vec3 rayDir = vec3(uv, 1.0);

        // calculate ray origin
        vec3 rayOrigin = vec3(0.0, 0.0, -marchDepth);

        // calculate ray length
        float rayLength = length(rayDir);

        // calculate raymarch step
        vec3 raymarchStep = rayDir / rayLength;

        // calculate raymarch position
        vec3 raymarchPos = rayOrigin + raymarchStep * i;

        // calculate distance to torus
        float distToTorus = length(raymarchPos.xz) - 1.0;

        // check if we hit the torus
        if (distToTorus < 0.0) {
            // calculate normal
            vec3 normal = normalize(raymarchPos.xz);

            // calculate lighting
            float lighting = max(0.0, dot(normal, vec3(0.0, 0.0, 1.0)));

            // calculate color
            col = vec3(lighting);
            break;
        }
    }

    // fade out
    col *= smoothstep(0.0, marchFade, length(col));

    // output color
    fragColor = vec4(col, 1.0);
}