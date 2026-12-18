void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Ray origin
    vec3 ro = vec3(0.0, 0.0, -5.0);

    // Ray direction
    vec3 rd = normalize(vec3(uv*2.0-1.0, 1.0));

    // Raymarch parameters
    float t = 0.0;
    float maxDist = 100.0;

    // Floor plane
    float floorDist = dot(rd, vec3(0.0, 1.0, 0.0));

    // Sphere
    vec3 spherePos = vec3(0.0, 0.0, 0.0);
    float sphereRad = 1.0;
    float sphereDist = length(rd - spherePos);

    // Raymarch loop
    for (int i = 0; i < 64; i++) {
        // Calculate distance to floor plane
        float dist = floorDist + t;

        // Calculate distance to sphere
        float sphereDist = length(rd - spherePos);

        // Check for intersection with floor plane
        if (dist < 0.001) {
            // If intersection, set color to floor color
            fragColor = vec4(0.5, 0.5, 0.5, 1.0);
            return;
        }

        // Check for intersection with sphere
        if (sphereDist < sphereRad) {
            // If intersection, set color to sphere color
            fragColor = vec4(1.0, 0.0, 0.0, 1.0);
            return;
        }

        // Move ray origin along ray direction
        ro += rd * 0.1;

        // Update ray direction
        rd = normalize(rd);

        // Increment t
        t += 0.1;
    }

    // If no intersection, set color to background color
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}