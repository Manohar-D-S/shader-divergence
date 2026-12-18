void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Input variables
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Raymarch parameters
    vec3 ro = vec3(0.0, 0.0, 5.0); // Camera position
    vec3 rd = normalize(vec3(uv, -1.0)); // Ray direction
    float t = 0.0; // Distance along the ray
    float maxDist = 100.0; // Maximum distance to march
    float epsilon = 0.001; // Precision for intersection

    // Raymarch loop
    for (int i = 0; i < 128; i++)
    {
        vec3 p = ro + rd * t; // Current point on the ray
        float d = length(p) - 1.0; // Distance to the sphere

        if (d < epsilon) // Intersection found
        {
            break;
        }

        t += d; // Move along the ray

        if (t > maxDist) // Maximum distance reached
        {
            break;
        }
    }

    // Floor plane
    float floorDist = p.y + 1.0; // Distance to the floor plane
    if (floorDist < epsilon)
    {
        t = floorDist; // Intersection with the floor
    }

    // Calculate final color
    vec3 col = vec3(0.0);
    if (t < maxDist)
    {
        // Sphere color
        col = vec3(1.0, 0.0, 0.0);
    }
    else
    {
        // Floor color
        col = vec3(0.0, 0.5, 0.0);
    }

    // Apply lighting
    vec3 lightDir = normalize(vec3(0.0, 1.0, -1.0)); // Light direction
    float diffuse = max(dot(normalize(vec3(p)), lightDir), 0.0);
    col *= diffuse;

    // Output final color
    fragColor = vec4(col, 1.0);
}