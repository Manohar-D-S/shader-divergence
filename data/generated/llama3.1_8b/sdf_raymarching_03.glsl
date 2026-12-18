void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Metaball parameters
    const int numMetaballs = 5;
    vec3 metaballs[numMetaballs];
    metaballs[0] = vec3(0.5, 0.5, 0.5);
    metaballs[1] = vec3(0.2, 0.8, 0.2);
    metaballs[2] = vec3(0.8, 0.2, 0.8);
    metaballs[3] = vec3(0.1, 0.9, 0.1);
    metaballs[4] = vec3(0.9, 0.1, 0.9);

    // Raymarching parameters
    const float maxDistance = 100.0;
    const float minDistance = 0.01;
    const float stepSize = 0.1;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv, 1.0));

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -10.0);

    // Distance to the first metaball
    float dist = maxDistance;

    // Raymarching loop
    for (int i = 0; i < 128; i++) {
        // Calculate distance to the current metaball
        float d = length(metaballs[0] - (rayOrigin + rayDir * dist));

        // Check if we hit a metaball
        if (d < minDistance) {
            // If we hit a metaball, calculate the color
            fragColor = vec4(1.0, 0.0, 0.0, 1.0);
            break;
        }

        // Move the ray forward
        dist += stepSize;

        // Check if we exceeded the maximum distance
        if (dist > maxDistance) {
            // If we exceeded the maximum distance, the scene is empty
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
            break;
        }
    }
}