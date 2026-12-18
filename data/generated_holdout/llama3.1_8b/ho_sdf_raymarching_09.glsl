void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Rotation
    float rot = sin(t) * 0.5;

    // Raymarch settings
    float marchStep = 0.1;
    float maxDist = 100.0;
    float minDist = 0.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv * 2.0 - 1.0, rot));

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);

    // Raymarch
    float dist = 0.0;
    for (int i = 0; i < 128; i++) {
        // Intersection with plane
        if (rayDir.y > 0.0) {
            dist = maxDist;
            break;
        }

        // Intersection with cube
        vec3 cubePos = rayOrigin + rayDir * dist;
        if (cubePos.x > -1.0 || cubePos.x < 1.0 ||
            cubePos.y > -1.0 || cubePos.y < 1.0 ||
            cubePos.z > -1.0 || cubePos.z < 1.0) {
            dist = maxDist;
            break;
        }

        // Intersection with sphere
        vec3 spherePos = vec3(0.0, 0.0, 0.0);
        float sphereRad = 1.0;
        float sphereDist = length(cubePos - spherePos) - sphereRad;
        if (sphereDist < 0.0) {
            dist = maxDist;
            break;
        }

        // Soft shadowing
        float softShadow = 1.0;
        for (int j = 0; j < 4; j++) {
            vec3 shadowPos = cubePos + rayDir * (sphereDist + 0.1);
            softShadow *= 1.0 - step(0.0, length(shadowPos - spherePos) - sphereRad);
        }

        // March step
        dist += marchStep;
        if (dist > maxDist) {
            break;
        }
    }

    // Color
    vec3 col = vec3(0.0);
    if (dist < maxDist) {
        col = vec3(1.0, 0.0, 0.0); // Red color for cube
    } else {
        col = vec3(0.0, 0.0, 1.0); // Blue color for background
    }

    // Output
    fragColor = vec4(col, 1.0);
}