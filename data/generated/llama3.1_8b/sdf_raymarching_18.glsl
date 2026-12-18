void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Torus parameters
    float majorRadius = 0.5;
    float minorRadius = 0.2;

    // Raymarch parameters
    float marchSteps = 64.0;
    float marchDistance = 0.0;

    // Ray direction
    vec3 rayDir = vec3(uv, 1.0);

    // Normalized ray direction
    rayDir = normalize(rayDir);

    // Torus center
    vec3 torusCenter = vec3(0.5, 0.5, 0.0);

    // Torus normal
    vec3 torusNormal = vec3(
        (uv.x - 0.5) * (uv.x - 0.5) * (1.0 - minorRadius / majorRadius),
        (uv.y - 0.5) * (uv.y - 0.5) * (1.0 - minorRadius / majorRadius),
        0.0
    );

    // Raymarch
    for (int i = 0; i < int(marchSteps); i++)
    {
        // Calculate distance to surface
        float distance = length(torusNormal * rayDir);

        // If distance is too large, exit
        if (distance > 1.0)
        {
            break;
        }

        // Move ray forward
        marchDistance += distance;

        // Calculate new normal
        torusNormal = vec3(
            (uv.x - 0.5) * (uv.x - 0.5) * (1.0 - minorRadius / (majorRadius + marchDistance)),
            (uv.y - 0.5) * (uv.y - 0.5) * (1.0 - minorRadius / (majorRadius + marchDistance)),
            0.0
        );
    }

    // Lighting
    vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
    float lightIntensity = max(0.0, dot(torusNormal, lightDir));

    // Color
    vec3 color = vec3(1.0, 1.0, 1.0) * lightIntensity;

    // Output
    fragColor = vec4(color, 1.0);
}