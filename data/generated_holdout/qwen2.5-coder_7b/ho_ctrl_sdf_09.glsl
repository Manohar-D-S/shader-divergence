void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Constants
    const float PI = 3.141592653589793;
    const float EPSILON = 0.0001;
    const float SHADOW_BIAS = 0.001;

    // Input parameters
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));
    vec3 cameraRight = normalize(cross(cameraDir, vec3(0.0, 1.0, 0.0)));
    vec3 cameraUp = normalize(cross(cameraRight, cameraDir));

    // Time-based rotation
    float angle = iTime * 0.5;
    mat3 rotationMatrix = mat3(
        cos(angle), -sin(angle), 0.0,
        sin(angle), cos(angle), 0.0,
        0.0, 0.0, 1.0
    );

    // Raymarch parameters
    float maxDistance = 100.0;
    float minDistance = 0.01;
    float stepSize = 0.01;

    // Raymarch loop
    vec3 rayOrigin = cameraPos;
    vec3 rayDirection = normalize(rotationMatrix * cameraDir);
    float distance = 0.0;

    for (int i = 0; i < 256; i++) {
        vec3 point = rayOrigin + rayDirection * distance;
        float sphereRadius = 1.0;
        vec3 sphereCenter = vec3(0.0, 0.0, 0.0);
        float sphereDistance = length(point - sphereCenter) - sphereRadius;

        if (sphereDistance < EPSILON) {
            // Hit the sphere
            vec3 normal = normalize(point - sphereCenter);
            vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
            float diffuse = max(dot(normal, lightDir), 0.0);

            // Soft shadowing
            float shadow = 1.0;
            vec3 shadowRayOrigin = point + normal * SHADOW_BIAS;
            vec3 shadowRayDirection = normalize(vec3(1.0, 1.0, -1.0));
            float shadowDistance = 0.0;
            for (int j = 0; j < 64; j++) {
                shadowDistance += stepSize;
                vec3 shadowPoint = shadowRayOrigin + shadowRayDirection * shadowDistance;
                float shadowSphereDistance = length(shadowPoint - sphereCenter) - sphereRadius;
                if (shadowSphereDistance < EPSILON) {
                    shadow = 0.0;
                    break;
                }
            }

            fragColor = vec4(vec3(diffuse) * shadow, 1.0);
            return;
        }

        if (sphereDistance > maxDistance) {
            break;
        }

        distance += sphereDistance;
    }

    // Background color
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}