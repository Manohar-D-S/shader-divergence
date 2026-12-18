void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to -1 to 1

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));

    // Animation parameters
    float time = iTime * 0.5;

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;

    // Raymarch loop
    float dist = 0.0;
    vec3 pos = cameraPos;
    for (int i = 0; i < 128; i++)
    {
        dist = sphere(pos, 1.0);
        if (dist < minDist)
            break;
        pos += cameraDir * dist;
    }

    // Calculate color
    vec3 color = vec3(0.0);
    if (dist < maxDist)
    {
        // Sphere hit
        vec3 normal = normalize(pos);
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);
        color = vec3(1.0, 0.0, 0.0) * diffuse;
    }
    else
    {
        // Plane hit
        vec3 planeNormal = vec3(0.0, 1.0, 0.0);
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(planeNormal, lightDir), 0.0);
        color = vec3(0.0, 1.0, 0.0) * diffuse;
    }

    // Output color
    fragColor = vec4(color, 1.0);
}

// Sphere function
float sphere(vec3 p, float r)
{
    return length(p) - r;
}