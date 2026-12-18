void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Raymarch parameters
    vec3 ro = vec3(0.0, 0.0, -5.0); // Ray origin
    vec3 rd = normalize(vec3(uv*2.0-1.0, 1.0)); // Ray direction
    float t = 0.0; // Raymarch distance

    // Floor plane parameters
    vec3 floorNormal = vec3(0.0, 1.0, 0.0);
    float floorDist = 0.0;

    // Raymarch loop
    for (int i = 0; i < 64; i++) {
        // Calculate intersection with floor plane
        float floorDist2 = dot(floorNormal, ro) + dot(floorNormal, rd*t);
        if (floorDist2 < floorDist) {
            floorDist = floorDist2;
            if (floorDist < 0.0) {
                // Ray hits floor plane
                break;
            }
        }

        // Calculate intersection with sphere
        vec3 spherePos = ro + rd*t;
        float sphereDist = length(spherePos) - 1.0;
        if (sphereDist < 0.0) {
            // Ray hits sphere
            break;
        }

        // Marching step
        t += sphereDist;
    }

    // Color the sphere
    if (floorDist < 0.0) {
        // Ray hits floor plane
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    } else {
        // Ray hits sphere
        vec3 sphereNormal = normalize(spherePos);
        vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
        float diffuse = max(0.0, dot(sphereNormal, lightDir));
        fragColor = vec4(diffuse, diffuse, diffuse, 1.0);
    }
}