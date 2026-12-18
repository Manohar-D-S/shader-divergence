uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Ray origin and direction
    vec3 rayOrigin = vec3(0.0, 0.0, -5.0); // Ray origin
    vec3 rayDirection = normalize(vec3(uv, 1.0)); // Ray direction

    // Raymarch settings
    float marchStep = 0.1;
    float maxMarchDistance = 100.0;

    // Raymarch variables
    vec3 currentPos = rayOrigin;
    float currentDistance = 0.0;

    // Raymarch loop
    for (int i = 0; i < 128; i++) {
        // Calculate distance to sphere
        float sphereDistance = length(currentPos - vec3(0.0, 0.0, 0.0)) - 1.0;

        // Check if we've hit the sphere
        if (sphereDistance < 0.0) {
            // If we've hit the sphere, calculate the color
            vec3 color = vec3(1.0, 0.0, 0.0); // Red color
            fragColor = vec4(color, 1.0);
            return;
        }

        // If we haven't hit the sphere, move the ray forward
        currentPos += rayDirection * marchStep;
        currentDistance += marchStep;

        // If we've exceeded the maximum march distance, exit the loop
        if (currentDistance > maxMarchDistance) {
            break;
        }
    }

    // If we haven't hit the sphere, calculate the color of the plane
    vec3 color = vec3(0.0, 0.0, 1.0); // Blue color
    fragColor = vec4(color, 1.0);
}