void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalize screen coordinates
    vec2 uv = (fragCoord.xy / iResolution.xy) * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv.x, uv.y, -1.0));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.001;
    float stepSize = 0.01;
    float t = 0.0;

    // Raymarch loop
    for (int i = 0; i < 256; i++)
    {
        vec3 p = cameraPos + cameraDir * t;
        float d = sphere(p, 1.0); // Sphere at origin with radius 1

        if (d < minDist)
        {
            // Calculate normal
            vec3 normal = normalize(vec3(
                sphere(vec3(p.x + minDist, p.y, p.z), 1.0) - d,
                sphere(vec3(p.x, p.y + minDist, p.z), 1.0) - d,
                sphere(vec3(p.x, p.y, p.z + minDist), 1.0) - d
            ));

            // Calculate lighting
            vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
            float diffuse = max(dot(normal, lightDir), 0.0);
            vec3 color = vec3(1.0, 0.5, 0.0) * diffuse;

            // Output color
            fragColor = vec4(color, 1.0);
            return;
        }

        if (d > maxDist)
        {
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }

        t += d * stepSize;
    }

    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}

// Sphere distance function
float sphere(vec3 p, float r)
{
    return length(p) - r;
}