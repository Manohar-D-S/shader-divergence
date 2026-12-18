void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Raymarch parameters
    const float marchSteps = 64.0;
    const float sphereRadius = 0.5;
    const float floorHeight = 0.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv - 0.5, 1.0));

    // Ray origin
    vec3 rayOrigin = vec3(0.0, floorHeight, 0.0);

    // Raymarch
    float t = 0.0;
    for (int i = 0; i < int(marchSteps); i++)
    {
        // Calculate point along ray
        vec3 point = rayOrigin + t * rayDir;

        // Check if point is inside sphere
        float dist = length(point - vec3(0.0, 0.0, 0.0)) - sphereRadius;
        if (dist < 0.001)
        {
            // If point is inside sphere, render sphere
            fragColor = vec4(1.0, 0.0, 0.0, 1.0);
            break;
        }

        // Check if point is below floor
        if (point.y < floorHeight)
        {
            // If point is below floor, render floor
            fragColor = vec4(0.0, 0.0, 1.0, 1.0);
            break;
        }

        // Increment t for next iteration
        t += 0.1;
    }

    // If raymarched distance exceeds max steps, render background
    if (t > marchSteps)
    {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}