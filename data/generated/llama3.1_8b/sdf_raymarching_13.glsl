void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Rotation
    float rot = sin(t * 0.1) * 3.14;

    // Raymarch settings
    float marchStep = 0.1;
    float maxDist = 100.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv * 2.0 - 1.0, 1.0));

    // Rotation matrix
    mat3 rotMat = mat3(
        cos(rot), -sin(rot), 0.0,
        sin(rot),  cos(rot), 0.0,
        0.0,      0.0,      1.0
    );

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);

    // Raymarch
    float dist = 0.0;
    for (int i = 0; i < 128; i++) {
        // Intersection with cube
        vec3 cubePos = rayOrigin + dist * rayDir;
        vec3 cubeNormal = normalize(cubePos - vec3(0.5, 0.5, 0.5));
        cubeNormal = rotMat * cubeNormal;

        // Soft shadow
        float softShadow = 1.0;
        vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
        float lightDist = length(cubePos - lightDir);
        if (lightDist < 1.0) {
            softShadow = 0.0;
        } else {
            softShadow = 1.0 - smoothstep(0.0, 1.0, lightDist);
        }

        // Exit if we hit something
        if (cubeNormal.z > 0.0) {
            break;
        }

        // March forward
        dist += marchStep;
        if (dist > maxDist) {
            break;
        }
    }

    // Color
    vec3 col = vec3(0.0);
    if (dist < maxDist) {
        col = vec3(1.0, 0.0, 0.0); // Red
    }

    // Output
    fragColor = vec4(col, 1.0);
}