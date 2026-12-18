void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Torus parameters
    float majorRadius = 0.5;
    float minorRadius = 0.2;

    // Raymarch parameters
    float marchStep = 0.1;
    float maxMarch = 64.0;

    // Ray direction
    vec3 rayDir = vec3(uv, 1.0);

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, 0.0);

    // Raymarch
    float depth = 0.0;
    for (int i = 0; i < int(maxMarch); i++)
    {
        // Calculate distance to torus
        float torusDist = length(vec2(majorRadius + minorRadius * cos(atan(rayDir.y, rayDir.x)), minorRadius * sin(atan(rayDir.y, rayDir.x)))) - majorRadius;

        // Check if we hit the torus
        if (torusDist < marchStep)
        {
            // Calculate normal
            vec3 normal = normalize(vec3(majorRadius + minorRadius * cos(atan(rayDir.y, rayDir.x)), minorRadius * sin(atan(rayDir.y, rayDir.x)), 0.0));

            // Basic shading
            vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
            float diffuse = max(0.0, dot(normal, lightDir));
            vec3 color = vec3(diffuse);

            // Output
            fragColor = vec4(color, 1.0);
            return;
        }

        // Move ray forward
        rayOrigin += rayDir * marchStep;
        depth += marchStep;
    }

    // If we didn't hit the torus, output background color
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}