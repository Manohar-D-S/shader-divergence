void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Number of metaballs
    const int numMetaballs = 10;

    // Metaball properties
    vec3[] metaballPos = vec3[ numMetaballs ](
        vec3(-0.5, -0.5, 0.0),
        vec3( 0.0, -0.5, 0.0),
        vec3( 0.5, -0.5, 0.0),
        vec3(-0.5,  0.0, 0.0),
        vec3( 0.0,  0.0, 0.0),
        vec3( 0.5,  0.0, 0.0),
        vec3(-0.5,  0.5, 0.0),
        vec3( 0.0,  0.5, 0.0),
        vec3( 0.5,  0.5, 0.0),
        vec3( 0.0,  0.0, 1.0)
    );
    float[] metaballRadius = float[ numMetaballs ](
        0.1, 0.1, 0.1,
        0.1, 0.1, 0.1,
        0.1, 0.1, 0.1,
        0.1, 0.1, 0.1,
        0.1, 0.1, 0.1,
        0.1, 0.1, 0.1,
        0.1, 0.1, 0.1,
        0.1, 0.1, 0.1,
        0.1, 0.1, 0.1,
        0.1
    );

    // Raymarching variables
    vec3 rayOrigin = vec3(0.0);
    vec3 rayDirection = normalize(vec3(uv, 1.0));
    float t = 0.0;
    float maxDistance = 100.0;

    // Raymarch
    for (int i = 0; i < 128; i++) {
        // Calculate distance to metaball
        float d = 0.0;
        for (int j = 0; j < numMetaballs; j++) {
            d += metaballRadius[j] / length(metaballPos[j] - rayOrigin + rayDirection * t);
        }

        // Exit if distance is too large
        if (d > maxDistance) {
            break;
        }

        // Move ray forward
        t += d;
    }

    // Color
    vec3 color = vec3(0.0);
    for (int j = 0; j < numMetaballs; j++) {
        color += metaballRadius[j] / length(metaballPos[j] - rayOrigin + rayDirection * t);
    }

    // Output
    fragColor = vec4(color, 1.0);
}