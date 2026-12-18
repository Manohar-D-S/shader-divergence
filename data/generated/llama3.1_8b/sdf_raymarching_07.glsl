void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 10.0;

    // Number of metaballs
    const int numMetaballs = 5;

    // Metaball positions and radii
    vec3 metaballPositions[numMetaballs];
    float metaballRadii[numMetaballs];
    metaballPositions[0] = vec3(0.2, 0.2, 0.0);
    metaballPositions[1] = vec3(0.5, 0.5, 0.0);
    metaballPositions[2] = vec3(0.8, 0.8, 0.0);
    metaballPositions[3] = vec3(0.1, 0.9, 0.0);
    metaballPositions[4] = vec3(0.9, 0.1, 0.0);
    metaballRadii[0] = 0.1;
    metaballRadii[1] = 0.2;
    metaballRadii[2] = 0.3;
    metaballRadii[3] = 0.1;
    metaballRadii[4] = 0.2;

    // Raymarch distance
    float raymarchDistance = 0.0;

    // Ray direction
    vec3 rayDirection = normalize(vec3(uv, 1.0));

    // Ray origin
    vec3 rayOrigin = vec3(0.0);

    // Raymarch loop
    for (int i = 0; i < 64; i++) {
        // Calculate distance to metaball
        float distanceToMetaball = 0.0;
        for (int j = 0; j < numMetaballs; j++) {
            float d = length(metaballPositions[j] - rayOrigin) - metaballRadii[j];
            distanceToMetaball = max(distanceToMetaball, d);
        }

        // Exit if no metaball is close
        if (distanceToMetaball > 0.5) {
            break;
        }

        // Move ray origin forward
        rayOrigin += rayDirection * distanceToMetaball;

        // Accumulate color
        float color = 0.0;
        for (int j = 0; j < numMetaballs; j++) {
            float d = length(metaballPositions[j] - rayOrigin) - metaballRadii[j];
            color += smoothstep(0.0, metaballRadii[j], d);
        }

        // Add color to raymarch distance
        raymarchDistance += distanceToMetaball;
    }

    // Output color
    fragColor = vec4(color, 1.0);
}