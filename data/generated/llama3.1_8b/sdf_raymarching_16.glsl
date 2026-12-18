void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Raymarch parameters
    float marchSteps = 64.0;
    float sphereRadius = 0.5;
    float planeDistance = 1.0;

    // Ray direction
    vec3 rayDir = normalize(vec3(uv, 1.0));

    // Ray origin
    vec3 rayOrigin = vec3(0.0, 0.0, -planeDistance);

    // Raymarch
    float depth = 0.0;
    for (int i = 0; i < int(marchSteps); i++) {
        vec3 rayPos = rayOrigin + rayDir * depth;

        // Check for intersection with sphere
        float sphereDist = length(rayPos) - sphereRadius;
        if (sphereDist < 0.0) {
            // Intersection found, calculate color
            fragColor = vec4(0.0, 0.0, 0.0, 1.0); // Black
            break;
        }

        // Check for intersection with plane
        if (rayPos.z < -planeDistance) {
            // Intersection found, calculate color
            fragColor = vec4(0.0, 0.0, 0.0, 1.0); // Black
            break;
        }

        // Marching step
        depth += sphereDist / length(rayDir);
    }

    // Animate the sphere
    float anim = sin(t * 0.1 + uv.x * 10.0);
    sphereRadius += anim * 0.1;

    // Calculate final color
    if (depth < marchSteps) {
        // Inside the sphere
        fragColor = vec4(1.0, 0.0, 0.0, 1.0); // Red
    } else {
        // Outside the sphere
        fragColor = vec4(0.0, 0.0, 1.0, 1.0); // Blue
    }
}