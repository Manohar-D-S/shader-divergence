void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Number of metaballs
    const int numMetaballs = 10;

    // Metaball parameters
    vec3 metaballPositions[numMetaballs];
    float metaballRadii[numMetaballs];
    for (int i = 0; i < numMetaballs; i++) {
        metaballPositions[i] = vec3(sin(i * 0.1 + time), cos(i * 0.1 + time), 0.0);
        metaballRadii[i] = 0.1 + sin(i * 0.1 + time) * 0.1;
    }

    // Raymarch settings
    const float marchStep = 0.1;
    const float maxDistance = 100.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv, 1.0));

    // Current distance
    float currentDistance = 0.0;

    // Accumulator
    vec3 accumulator = vec3(0.0);

    // Raymarch loop
    for (int i = 0; i < int(maxDistance / marchStep); i++) {
        // Calculate distance to metaball
        float distanceToMetaball = maxDistance;
        for (int j = 0; j < numMetaballs; j++) {
            float d = length(metaballPositions[j] - rayDir * currentDistance);
            if (d < metaballRadii[j]) {
                d = metaballRadii[j] - d;
                distanceToMetaball = min(distanceToMetaball, d);
            }
        }

        // Exit if no metaball is close
        if (distanceToMetaball > 0.01) {
            break;
        }

        // Accumulate color
        accumulator += vec3(1.0 - distanceToMetaball);

        // Move ray forward
        currentDistance += marchStep;
    }

    // Output color
    fragColor = vec4(accumulator, 1.0);
}