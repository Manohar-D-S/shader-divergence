void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Torus parameters
    float majorRadius = 0.5;
    float minorRadius = 0.2;

    // Raymarch parameters
    float marchStep = 0.1;
    float maxDistance = 10.0;

    // Ray direction
    vec3 rayDir = vec3(uv, 1.0);

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -majorRadius);

    // Raymarch
    float depth = 0.0;
    for (int i = 0; i < 64; i++) {
        // Calculate distance to torus
        float dist = distance(rayOrigin, rayDir * majorRadius) - minorRadius;

        // Check if we're inside the torus
        if (dist < 0.0) {
            // Calculate normal
            vec3 normal = normalize(rayDir * majorRadius - rayOrigin);

            // Calculate lighting
            vec3 lightDir = normalize(vec3(0.5, 1.0, 0.5));
            float light = max(0.0, dot(normal, lightDir));

            // Calculate color
            vec3 color = vec3(1.0, 1.0, 1.0) * light;

            // Output color
            fragColor = vec4(color, 1.0);

            // Return
            return;
        }

        // Move ray origin
        rayOrigin += rayDir * marchStep;

        // Check if we've reached max distance
        if (depth > maxDistance) {
            // Output background color
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);

            // Return
            return;
        }

        // Increment depth
        depth += marchStep;
    }

    // Output background color
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}