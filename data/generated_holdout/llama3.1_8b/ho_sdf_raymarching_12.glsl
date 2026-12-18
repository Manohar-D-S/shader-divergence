void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Raymarch parameters
    float marchStep = 0.1;
    float maxDistance = 100.0;

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);

    // Ray direction
    vec3 rayDirection = normalize(vec3(uv, 1.0));

    // Raymarch
    float distance = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 rayPos = rayOrigin + rayDirection * distance;
        float sphereDistance = length(rayPos) - 1.0;
        if (sphereDistance < 0.0) {
            // Hit the sphere
            fragColor = vec4(1.0, 0.0, 0.0, 1.0);
            return;
        }
        if (sphereDistance < marchStep) {
            // Hit the floor
            fragColor = vec4(0.0, 1.0, 0.0, 1.0);
            return;
        }
        distance += sphereDistance;
        if (distance > maxDistance) {
            // Ray missed
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }
    }

    // No hit
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}