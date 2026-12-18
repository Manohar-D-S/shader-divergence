void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Map to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, -5.0);
    vec3 cameraDir = normalize(vec3(uv, 1.0));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;
    int maxSteps = 128;

    // Raymarch loop
    float dist = 0.0;
    vec3 pos = cameraPos;
    for (int i = 0; i < maxSteps; i++)
    {
        vec3 p = pos;
        float d = sphere(p, 1.0); // Sphere at origin with radius 1
        dist += d;
        pos += cameraDir * d;

        if (d < minDist || dist > maxDist)
            break;
    }

    // Calculate color
    vec3 color = vec3(0.0);
    if (dist < maxDist)
    {
        // Phong shading
        vec3 normal = normalize(sphereNormal(pos, 1.0));
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);
        color = vec3(1.0, 0.5, 0.5) * diffuse;
    }

    // Output final color
    fragColor = vec4(color, 1.0);
}

// Sphere function
float sphere(vec3 p, float r)
{
    return length(p) - r;
}

// Sphere normal function
vec3 sphereNormal(vec3 p, float r)
{
    return normalize(p);
}