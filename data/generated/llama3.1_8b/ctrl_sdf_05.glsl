void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Rotation
    float rotX = sin(time + uv.x * 10.0);
    float rotY = cos(time + uv.y * 10.0);

    // Raymarch settings
    const int MAX_STEPS = 64;
    const float MAX_DIST = 100.0;
    const float MIN_DIST = 0.01;

    // Ray direction
    vec3 rayDir = normalize(vec3(
        sin(rotX) * cos(rotY),
        cos(rotX) * cos(rotY),
        sin(rotY)
    ));

    // Ray origin
    vec3 rayOrigin = vec3(0.0);

    // Raymarch
    float dist = 0.0;
    for (int i = 0; i < MAX_STEPS; i++) {
        // Intersection with cube
        vec3 cubePos = rayOrigin + rayDir * dist;
        if (cubePos.x < -1.0 || cubePos.x > 1.0 || cubePos.y < -1.0 || cubePos.y > 1.0 || cubePos.z < -1.0 || cubePos.z > 1.0) {
            break;
        }

        // Intersection with plane
        if (dot(cubePos, rayDir) < 0.0) {
            break;
        }

        // Soft shadows
        float softShadow = 0.0;
        for (int j = 0; j < 10; j++) {
            vec3 shadowPos = cubePos + rayDir * (j * 0.1);
            if (shadowPos.x < -1.0 || shadowPos.x > 1.0 || shadowPos.y < -1.0 || shadowPos.y > 1.0 || shadowPos.z < -1.0 || shadowPos.z > 1.0) {
                softShadow += 1.0;
            }
        }
        softShadow /= 10.0;

        // Distance estimation
        dist += dot(cubePos, rayDir);

        // Termination condition
        if (dist > MAX_DIST) {
            break;
        }
    }

    // Color
    vec3 col = vec3(0.0);
    if (dist < MAX_DIST) {
        col = vec3(1.0 - softShadow);
    }

    // Output
    fragColor = vec4(col, 1.0);
}