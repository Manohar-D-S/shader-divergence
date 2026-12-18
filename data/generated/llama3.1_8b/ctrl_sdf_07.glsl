void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Metaball parameters
    const int numMetaballs = 10;
    vec3 metaballPositions[numMetaballs];
    vec3 metaballColors[numMetaballs];
    float metaballRadii[numMetaballs];

    // Initialize metaball positions, colors, and radii
    for (int i = 0; i < numMetaballs; i++) {
        metaballPositions[i] = vec3(sin(i * 0.1 + t), cos(i * 0.1 + t), 0.0);
        metaballColors[i] = vec3(sin(i * 0.1), cos(i * 0.1), 0.0);
        metaballRadii[i] = 0.1 + sin(i * 0.1);
    }

    // Raymarch parameters
    const float maxDistance = 100.0;
    const float stepSize = 0.1;

    // Ray origin and direction
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0);
    vec3 rayDirection = normalize(vec3(uv, 1.0));

    // Raymarch
    float distance = 0.0;
    for (int i = 0; i < int(maxDistance / stepSize); i++) {
        // Calculate distance to metaball
        float d = 0.0;
        for (int j = 0; j < numMetaballs; j++) {
            vec3 metaballPosition = metaballPositions[j];
            float metaballRadius = metaballRadii[j];
            float metaballDistance = length(rayOrigin - metaballPosition);
            d += metaballRadius / metaballDistance;
        }

        // Check if we've reached the background
        if (d < 0.001) {
            break;
        }

        // Move ray origin along ray direction
        rayOrigin += rayDirection * stepSize;

        // Accumulate color
        vec3 color = vec3(0.0, 0.0, 0.0);
        for (int j = 0; j < numMetaballs; j++) {
            vec3 metaballPosition = metaballPositions[j];
            float metaballRadius = metaballRadii[j];
            float metaballDistance = length(rayOrigin - metaballPosition);
            color += metaballColors[j] * metaballRadius / metaballDistance;
        }

        // Check for NaN and Inf
        if (isinf(color.x) || isinf(color.y) || isinf(color.z) || isnan(color.x) || isnan(color.y) || isnan(color.z)) {
            color = vec3(0.0, 0.0, 0.0);
        }

        // Accumulate color
        color *= 0.1;

        // Check for division by zero
        if (d == 0.0) {
            color = vec3(0.0, 0.0, 0.0);
        }

        // Accumulate color
        fragColor += vec4(color, 1.0);
        distance += stepSize;
    }

    // Finalize color
    fragColor /= distance;
    fragColor.rgb /= fragColor.a;
}