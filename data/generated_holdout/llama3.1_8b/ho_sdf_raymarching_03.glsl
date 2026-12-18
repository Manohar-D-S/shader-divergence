void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);
    vec3 rayOrigin = vec3(0.0);
    vec3 rayDir = vec3(0.0);
    vec3 rayPos = vec3(0.0);
    float depth = 0.0;
    float maxDepth = 100.0;

    // Set up the ray direction
    rayOrigin = vec3(0.0);
    rayDir = normalize(vec3(uv, 1.0));

    // Raymarch
    for (int i = 0; i < maxDepth; i++) {
        rayPos = rayOrigin + rayDir * depth;
        float dist = length(rayPos);
        if (dist > 10.0) {
            break;
        }

        // Calculate the metaball contribution
        float metaballContribution = 0.0;
        metaballContribution += metaball(rayPos, vec3(0.5, 0.5, 0.0), 1.0);
        metaballContribution += metaball(rayPos, vec3(0.0, 0.5, 0.5), 1.0);
        metaballContribution += metaball(rayPos, vec3(0.5, 0.0, 0.5), 1.0);
        metaballContribution += metaball(rayPos, vec3(0.0, 0.5, 0.0), 1.0);

        // Add the metaball contribution to the color
        col += metaballContribution * vec3(1.0, 0.0, 0.0);

        // Increase the depth
        depth += 0.1;
    }

    // Output the color
    fragColor = vec4(col, 1.0);
}

// Metaball function
float metaball(vec3 p, vec3 center, float radius) {
    float d = length(p - center);
    return smoothstep(radius, radius + 0.1, d);
}