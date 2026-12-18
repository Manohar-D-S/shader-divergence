#define PI 3.14159265359

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Rotation
    float rot = sin(t);

    // Cube size
    float cubeSize = 2.0;

    // Raymarch settings
    float marchSteps = 64.0;
    float marchDistance = 0.0;
    float marchStepSize = 1.0 / marchSteps;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv * 2.0 - 1.0, rot));

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -cubeSize);

    // Raymarch
    for (int i = 0; i < int(marchSteps); i++) {
        // Calculate distance to cube
        float dist = distance(rayOrigin, rayOrigin + rayDir * marchDistance);

        // Check if we hit the cube
        if (dist < 0.001) {
            // Calculate normal
            vec3 normal = normalize(rayDir);

            // Calculate diffuse color
            vec3 diffuse = vec3(0.5, 0.2, 0.1);

            // Calculate ambient color
            vec3 ambient = vec3(0.1, 0.1, 0.1);

            // Calculate final color
            vec3 color = diffuse * 0.8 + ambient;

            // Soft shadowing
            float shadow = 0.0;
            for (int j = 0; j < 5; j++) {
                vec3 shadowDir = normalize(rayDir + vec3(0.0, 0.0, 0.1));
                float shadowDist = distance(rayOrigin, rayOrigin + shadowDir * marchDistance);
                if (shadowDist < 0.01) {
                    shadow += 0.1;
                }
            }
            color *= 1.0 - shadow;

            // Output color
            fragColor = vec4(color, 1.0);
            return;
        }

        // Move ray origin
        marchDistance += marchStepSize;
    }

    // If we didn't hit the cube, output black
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}