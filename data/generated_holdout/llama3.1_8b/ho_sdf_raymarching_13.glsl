void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Rotation
    float rot = sin(time);

    // Cube size
    float cubeSize = 2.0;

    // Raymarch settings
    float marchStep = 0.1;
    float maxDistance = 100.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv, 1.0));

    // Rotation matrix
    mat3 rotMat = mat3(
        cos(rot), -sin(rot), 0.0,
        sin(rot),  cos(rot), 0.0,
        0.0,      0.0,      1.0
    );

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -cubeSize);

    // Raymarch
    float depth = 0.0;
    for (int i = 0; i < 128; i++) {
        // Intersection with cube
        vec3 cubePos = rayOrigin + rotMat * rayDir * depth;
        if (cubePos.x < -cubeSize || cubePos.x > cubeSize ||
            cubePos.y < -cubeSize || cubePos.y > cubeSize ||
            cubePos.z < -cubeSize || cubePos.z > cubeSize) {
            break;
        }

        // Soft shadowing
        float shadow = 0.0;
        for (int j = 0; j < 8; j++) {
            vec3 lightDir = normalize(vec3(0.0, 0.0, 1.0));
            vec3 lightPos = cubePos + lightDir * 0.1;
            if (lightPos.x < -cubeSize || lightPos.x > cubeSize ||
                lightPos.y < -cubeSize || lightPos.y > cubeSize ||
                lightPos.z < -cubeSize || lightPos.z > cubeSize) {
                shadow += 0.1;
            }
        }
        shadow = clamp(shadow, 0.0, 1.0);

        // Color
        fragColor = vec4(1.0 - shadow, 1.0 - shadow, 1.0 - shadow, 1.0);
        break;
    }
}