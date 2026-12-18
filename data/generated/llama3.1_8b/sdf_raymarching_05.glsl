void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Raymarch settings
    const int MAX_STEPS = 64;
    const float MAX_DIST = 100.0;
    const float MIN_DIST = 0.01;

    // Camera settings
    const vec3 cameraPos = vec3(0.0, 0.0, -5.0);
    const vec3 cameraDir = normalize(vec3(uv.x - 0.5, uv.y - 0.5, 1.0));

    // Raymarch
    vec3 rayOrigin = cameraPos;
    vec3 rayDir = cameraDir;

    float dist = 0.0;
    for (int i = 0; i < MAX_STEPS; i++) {
        // Intersection with cube
        vec3 cubePos = rayOrigin + rayDir * dist;
        vec3 cubeNormal = normalize(cubePos);
        vec3 cubeSize = vec3(1.0, 1.0, 1.0);

        if (cubePos.x < cubeSize.x && cubePos.x > -cubeSize.x &&
            cubePos.y < cubeSize.y && cubePos.y > -cubeSize.y &&
            cubePos.z < cubeSize.z && cubePos.z > -cubeSize.z) {
            // Soft shadow
            float shadow = 0.0;
            for (int j = 0; j < 5; j++) {
                vec3 shadowPos = cubePos + cubeNormal * (cubeSize.x + 0.1);
                shadow += step(0.0, length(shadowPos - cameraPos));
            }
            shadow /= 5.0;
            shadow = 1.0 - shadow;

            // Lighting
            vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
            float light = max(0.0, dot(cubeNormal, lightDir));

            // Color
            vec3 color = vec3(1.0, 1.0, 1.0) * light * shadow;

            fragColor = vec4(color, 1.0);
            return;
        }

        // Distance estimate
        float distEst = length(rayDir);

        // Step
        if (distEst > MAX_DIST) {
            break;
        }

        // Update ray
        rayOrigin += rayDir * distEst;
        rayDir = normalize(rayDir + cubeNormal * 0.1);
        dist += distEst;
    }

    // No intersection
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}