// Shadertoy-style GLSL shader for a raymarched blobby metaball scene

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Resolution and time
    vec2 iResolution = vec2(800.0, 600.0);
    float iTime = iGlobalTime;

    // Normalize screen coordinates
    vec2 uv = (fragCoord.xy / iResolution.xy) * 2.0 - 1.0;

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv.x, uv.y, -1.0));
    vec3 cameraRight = normalize(cross(cameraDir, vec3(0.0, 1.0, 0.0)));
    vec3 cameraUp = normalize(cross(cameraRight, cameraDir));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.001;
    int maxSteps = 256;

    // Metaball parameters
    vec3 metaballs[3];
    metaballs[0] = vec3(0.0, 0.0, 0.0);
    metaballs[1] = vec3(2.0, 0.0, 0.0);
    metaballs[2] = vec3(-2.0, 0.0, 0.0);
    float metaballRadius = 1.0;

    // Raymarch loop
    float dist = 0.0;
    for (int i = 0; i < maxSteps; i++)
    {
        vec3 p = cameraPos + cameraDir * dist;
        float d = 0.0;
        for (int j = 0; j < 3; j++)
        {
            d += length(p - metaballs[j]) - metaballRadius;
        }
        dist += d * 0.5;
        if (d < minDist)
        {
            break;
        }
        if (dist > maxDist)
        {
            dist = maxDist;
            break;
        }
    }

    // Calculate color
    vec3 color = vec3(0.0);
    if (dist < maxDist)
    {
        vec3 normal = vec3(0.0);
        for (int i = 0; i < 3; i++)
        {
            vec3 p = cameraPos + cameraDir * dist;
            vec3 dir = normalize(p - metaballs[i]);
            normal += dir * length(p - metaballs[i]) - metaballRadius;
        }
        normal = normalize(normal);

        // Simple lighting
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);
        color = vec3(1.0, 0.5, 0.5) * diffuse;
    }

    // Output color
    fragColor = vec4(color, 1.0);
}