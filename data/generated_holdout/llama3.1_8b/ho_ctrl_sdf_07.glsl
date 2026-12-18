void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Number of blobs
    const int numBlobs = 10;

    // Blob properties
    vec3[] blobPos = vec3[ numBlobs ];
    vec3[] blobCol = vec3[ numBlobs ];
    float[] blobRad = float[ numBlobs ];

    // Initialize blob properties
    for (int i = 0; i < numBlobs; i++) {
        blobPos[i] = vec3(
            sin(i * 0.1 + t) * 0.5 + 0.5,
            cos(i * 0.1 + t) * 0.5 + 0.5,
            0.0
        );
        blobCol[i] = vec3(
            sin(i * 0.1 + t) * 0.5 + 0.5,
            cos(i * 0.1 + t) * 0.5 + 0.5,
            0.0
        );
        blobRad[i] = 0.1 + sin(i * 0.1 + t) * 0.05;
    }

    // Raymarch settings
    const float marchSteps = 64.0;
    const float marchDist = 4.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv, 1.0));

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, 0.0);

    // Raymarch
    float depth = 0.0;
    for (int i = 0; i < int(marchSteps); i++) {
        // Calculate distance to blob
        float dist = 1e32;
        for (int j = 0; j < numBlobs; j++) {
            float d = length(blobPos[j] - rayOrigin - rayDir * depth);
            dist = min(dist, d - blobRad[j]);
        }

        // Exit if no blob is found
        if (dist < 1e-3) {
            break;
        }

        // Move ray forward
        depth += dist;
        rayOrigin += rayDir * dist;
    }

    // Color
    vec3 col = vec3(0.0, 0.0, 0.0);
    for (int i = 0; i < numBlobs; i++) {
        float d = length(blobPos[i] - rayOrigin);
        if (d < blobRad[i]) {
            col += blobCol[i];
        }
    }

    // Output
    fragColor = vec4(col, 1.0);
}