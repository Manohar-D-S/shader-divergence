void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize the pixel coordinates to [-1, 1]
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;
    float t = 0.0;

    // Raymarch loop
    for (int i = 0; i < 128; i++)
    {
        vec3 p = cameraPos + cameraDir * t;
        float d = sphere(p, vec3(0.0, 0.0, 0.0), 1.0);
        if (d < minDist)
        {
            break;
        }
        t += d * stepSize;
        if (t > maxDist)
        {
            break;
        }
    }

    // Calculate the color
    vec3 color = vec3(0.0);
    if (t < maxDist)
    {
        // Sphere hit
        vec3 normal = normalize(sphereNormal(cameraPos + cameraDir * t, vec3(0.0, 0.0, 0.0), 1.0));
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);
        color = vec3(1.0, 0.5, 0.5) * diffuse;
    }
    else
    {
        // Plane hit
        vec3 planeNormal = vec3(0.0, 1.0, 0.0);
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(planeNormal, lightDir), 0.0);
        color = vec3(0.5, 0.5, 1.0) * diffuse;
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Sphere distance function
float sphere(vec3 p, vec3 center, float radius)
{
    return length(p - center) - radius;
}

// Sphere normal function
vec3 sphereNormal(vec3 p, vec3 center, float radius)
{
    return normalize(p - center);
}