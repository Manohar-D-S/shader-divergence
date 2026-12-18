#define PI 3.14159265359

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Ray origin
    vec3 ro = vec3(0.0, 0.0, -5.0);

    // Ray direction
    vec3 rd = normalize(vec3(uv - 0.5, 0.0));

    // Raymarch settings
    float marchDepth = 64.0;
    float marchStep = 0.1;

    // Scene variables
    float sphereRadius = 1.0;
    vec3 sphereCenter = vec3(0.0, -1.0, 0.0);

    // Raymarch loop
    for (float i = 0.0; i < marchDepth; i++) {
        // Calculate distance to floor plane
        float distToFloor = length(vec3(0.0, -1.0, 0.0) - ro);

        // Calculate distance to sphere
        float distToSphere = length(vec3(sphereCenter) - ro - rd * distToFloor);

        // Check for intersection with sphere
        if (distToSphere < sphereRadius) {
            // Calculate intersection point
            vec3 ip = ro + rd * distToFloor - sphereCenter * (sphereRadius / distToSphere);

            // Calculate normal at intersection point
            vec3 normal = normalize(ip - sphereCenter);

            // Calculate lighting
            vec3 lightDir = normalize(vec3(0.0, 1.0, 0.0));
            float light = max(0.0, dot(normal, lightDir));

            // Output color
            fragColor = vec4(vec3(light), 1.0);
            return;
        }

        // Move ray forward
        ro += rd * marchStep;
    }

    // No intersection found, output background color
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}