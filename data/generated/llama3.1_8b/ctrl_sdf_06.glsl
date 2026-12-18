void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Torus parameters
    float majorRadius = 0.5;
    float minorRadius = 0.2;

    // Raymarch settings
    float marchSteps = 64.0;
    float marchDistance = 0.0;

    // Camera settings
    vec3 cameraPosition = vec3(0.0, 0.0, -5.0);
    vec3 cameraDirection = vec3(0.0, 0.0, 1.0);

    // Ray direction
    vec3 rayDirection = normalize(cameraDirection);

    // Ray origin
    vec3 rayOrigin = cameraPosition;

    // Marching variables
    vec3 currentPoint = rayOrigin;
    vec3 previousPoint = rayOrigin;
    float currentDistance = 0.0;

    // Lighting variables
    vec3 lightPosition = vec3(0.0, 0.0, 5.0);
    vec3 lightDirection = normalize(lightPosition - cameraPosition);
    float lightIntensity = 1.0;

    // Raymarch loop
    for (int i = 0; i < int(marchSteps); i++) {
        // Calculate distance to torus
        float distanceToTorus = distance(currentPoint, vec3(majorRadius + minorRadius * cos(2.0 * 3.14159 * (currentPoint.x + currentPoint.z)), 0.0, minorRadius * sin(2.0 * 3.14159 * (currentPoint.x + currentPoint.z))));

        // Check if we've hit the torus
        if (distanceToTorus < 0.001) {
            // Calculate normal
            vec3 normal = normalize(vec3(
                (currentPoint.x + currentPoint.z) * minorRadius * sin(2.0 * 3.14159 * (currentPoint.x + currentPoint.z)),
                0.0,
                -majorRadius - minorRadius * cos(2.0 * 3.14159 * (currentPoint.x + currentPoint.z))
            ));

            // Calculate lighting
            float diffuse = max(0.0, dot(normal, lightDirection));
            vec3 color = vec3(diffuse * lightIntensity);

            // Output color
            fragColor = vec4(color, 1.0);
            return;
        }

        // Update marching variables
        previousPoint = currentPoint;
        currentPoint += rayDirection * distanceToTorus;
        currentDistance += distanceToTorus;

        // Check for infinite loop
        if (currentDistance > 100.0) {
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }
    }

    // If we've reached this point, we haven't hit the torus
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}