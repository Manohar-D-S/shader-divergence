void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Raymarch parameters
    vec3 ro = vec3(0.0, 0.0, -5.0); // Ray origin
    vec3 rd = normalize(vec3(uv, 1.0)); // Ray direction
    float t = 0.0; // Raymarch distance
    float tMax = 100.0; // Maximum raymarch distance

    // Floor plane
    vec3 p = ro + rd * t;
    float d = dot(p, vec3(0.0, 1.0, 0.0)); // Distance to floor plane

    // Raymarch sphere
    for (int i = 0; i < 64; i++) {
        p = ro + rd * t;
        float sphereDist = length(p) - 1.0;
        if (sphereDist < 0.01) {
            // Inside the sphere
            fragColor = vec4(1.0, 1.0, 1.0, 1.0);
            return;
        }
        if (sphereDist < 0.1) {
            // Close to the sphere
            fragColor = vec4(1.0, 0.0, 0.0, 1.0);
            return;
        }
        t += sphereDist * 0.1;
        if (t > tMax) {
            // Ray missed the sphere
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }
    }

    // Outside the sphere
    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}