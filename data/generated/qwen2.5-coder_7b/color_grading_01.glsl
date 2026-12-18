void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Input parameters
    vec2 uv = fragCoord / iResolution.xy;
    float time = iTime;

    // Scene parameters
    vec3 color = vec3(0.0);
    vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
    vec3 cameraPos = vec3(0.0, 0.0, 2.0);
    vec3 cameraDir = normalize(vec3(0.0, 0.0, -1.0));
    vec3 cameraRight = normalize(cross(vec3(0.0, 1.0, 0.0), cameraDir));
    vec3 cameraUp = normalize(cross(cameraDir, cameraRight));

    // Generate a ray
    vec3 rayOrigin = cameraPos;
    vec3 rayDirection = normalize(cameraDir + uv.x * cameraRight * 2.0 - uv.y * cameraUp * 2.0);

    // Scene objects
    vec3 sphereCenter = vec3(0.0, 0.0, -1.5);
    float sphereRadius = 1.0;

    // Ray-sphere intersection
    float a = dot(rayDirection, rayDirection);
    float b = 2.0 * dot(rayOrigin - sphereCenter, rayDirection);
    float c = dot(rayOrigin - sphereCenter, rayOrigin - sphereCenter) - sphereRadius * sphereRadius;
    float discriminant = b * b - 4.0 * a * c;

    if (discriminant >= 0.0)
    {
        float t = (-b - sqrt(discriminant)) / (2.0 * a);
        if (t > 0.0)
        {
            vec3 hitPoint = rayOrigin + t * rayDirection;
            vec3 normal = normalize(hitPoint - sphereCenter);
            float diffuse = max(dot(normal, lightDir), 0.0);
            color = vec3(1.0, 0.5, 0.2) * diffuse;
        }
    }

    // Chromatic aberration
    vec3 colorR = color * vec3(1.0, 0.95, 0.9);
    vec3 colorG = color * vec3(0.95, 1.0, 0.9);
    vec3 colorB = color * vec3(0.9, 0.9, 1.0);
    color = mix(colorR, colorG, uv.x * 0.1);
    color = mix(color, colorB, uv.y * 0.1);

    // Film grain
    vec2 grainUV = uv * iResolution.xy / 100.0;
    vec3 grain = vec3(rand(grainUV));
    color += grain * 0.05;

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Helper function to generate a pseudo-random number
float rand(vec2 co)
{
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}