void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Rotation
    float rot = sin(t);

    // Cube size
    float cubeSize = 1.0;

    // Raymarch settings
    float marchStep = 0.1;
    float maxMarch = 100.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv*2.0 - 1.0, rot));

    // Ray origin
    vec3 rayOrigin = vec3(0.0);

    // Raymarch
    float depth = 0.0;
    for (int i = 0; i < int(maxMarch); i++) {
        vec3 pos = rayOrigin + rayDir * depth;

        // Check if we hit the cube
        if (abs(pos.x) < cubeSize/2.0 && abs(pos.y) < cubeSize/2.0 && abs(pos.z) < cubeSize/2.0) {
            // If we hit the cube, calculate the shadow
            float shadow = 0.0;
            for (int j = 0; j < 10; j++) {
                vec3 shadowPos = pos + rayDir * (j * marchStep);
                if (abs(shadowPos.x) < cubeSize/2.0 && abs(shadowPos.y) < cubeSize/2.0 && abs(shadowPos.z) < cubeSize/2.0) {
                    shadow += 1.0;
                }
            }
            shadow /= 10.0;

            // Color the cube
            fragColor = vec4(1.0 - shadow, 0.0, 0.0, 1.0);
            return;
        }

        // Move the ray forward
        depth += marchStep;
    }

    // If we didn't hit the cube, color the background
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}