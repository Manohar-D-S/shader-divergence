void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to -1 to 1

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;
    int maxSteps = 256;

    // Metaball parameters
    vec3 metaballs[3];
    metaballs[0] = vec3(0.0, 0.0, 0.0);
    metaballs[1] = vec3(2.0, 0.0, 0.0);
    metaballs[2] = vec3(-2.0, 0.0, 0.0);
    float metaballRadius = 1.0;

    // Raymarch loop
    float dist = 0.0;
    vec3 rayPos = cameraPos;
    for (int i = 0; i < maxSteps; i++)
    {
        dist = scene(rayPos);
        if (dist < minDist)
            break;
        rayPos += cameraDir * dist * stepSize;
    }

    // Calculate color based on distance
    vec3 color = vec3(0.0);
    if (dist < maxDist)
    {
        color = vec3(1.0, 0.5, 0.0); // Orange color for the blob
    }
    else
    {
        color = vec3(0.0, 0.0, 0.0); // Black background
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Scene function to calculate distance to the nearest metaball
float scene(vec3 p)
{
    float minDist = 1000.0;
    for (int i = 0; i < 3; i++)
    {
        minDist = min(minDist, metaball(p - metaballs[i], metaballRadius));
    }
    return minDist;
}

// Metaball function
float metaball(vec3 p, float r)
{
    return r - length(p);
}