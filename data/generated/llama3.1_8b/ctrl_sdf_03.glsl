void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    // Define the number of metaballs and their initial positions
    const int numMetaballs = 10;
    vec3 metaballPos[numMetaballs];
    for (int i = 0; i < numMetaballs; i++) {
        metaballPos[i] = vec3(
            sin(i * 0.1 + iTime * 0.1),
            cos(i * 0.1 + iTime * 0.1),
            sin(i * 0.1 + iTime * 0.1)
        );
    }

    // Raymarch through the scene
    for (int i = 0; i < 64; i++) {
        vec3 rayPos = vec3(uv, 0.0);
        float dist = 0.0;

        // Check for intersection with each metaball
        for (int j = 0; j < numMetaballs; j++) {
            float d = length(rayPos - metaballPos[j]);
            if (d < 0.1 + sin(iTime * 0.1 + j * 0.1)) {
                // If we hit a metaball, add its color to the final color
                col += vec3(
                    sin(rayPos.x + metaballPos[j].x),
                    sin(rayPos.y + metaballPos[j].y),
                    sin(rayPos.z + metaballPos[j].z)
                ) * 0.1;
                break;
            }
            dist += d;
        }

        // If we didn't hit a metaball, add some background color
        if (dist < 1.0) {
            col += vec3(0.1, 0.1, 0.1) * (1.0 - dist);
        }

        // Move the ray forward
        rayPos += normalize(vec3(uv, 0.0)) * 0.1;
    }

    // Output the final color
    fragColor = vec4(col, 1.0);
}