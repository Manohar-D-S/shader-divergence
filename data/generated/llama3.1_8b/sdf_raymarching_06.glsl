void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Torus parameters
    float majorRadius = 0.5;
    float minorRadius = 0.2;

    // Raymarching parameters
    float marchStep = 0.1;
    float maxMarchDistance = 10.0;

    // Ray direction
    vec3 rayDir = vec3(uv, 1.0);

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -1.0);

    // Raymarching variables
    float marchDistance = 0.0;
    vec3 currentPos = rayOrigin;

    // Lighting variables
    vec3 lightDir = vec3(0.0, 0.0, 1.0);
    float lightIntensity = 1.0;

    // Raymarching loop
    for (int i = 0; i < 64; i++) {
        // Calculate distance to torus
        float torusDistance = distance(currentPos.xz, vec2(majorRadius + minorRadius * cos(currentPos.y), minorRadius * sin(currentPos.y)));

        // Check if we hit the torus
        if (torusDistance < 0.001) {
            // Calculate normal
            vec3 normal = normalize(vec3(-minorRadius * sin(currentPos.y), minorRadius * cos(currentPos.y), 0.0));

            // Calculate lighting
            float diffuse = max(0.0, dot(normal, lightDir));
            fragColor = vec4(diffuse * lightIntensity, 1.0);
            return;
        }

        // Move ray forward
        marchDistance += marchStep;
        currentPos += rayDir * marchStep;

        // Check if we've exceeded max distance
        if (marchDistance > maxMarchDistance) {
            fragColor = vec4(0.0);
            return;
        }
    }

    // If we didn't hit the torus, just return black
    fragColor = vec4(0.0);
}