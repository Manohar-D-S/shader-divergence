uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec3 col = vec3(0.0);

    // Raymarching variables
    vec3 ro = vec3(0.0, 0.0, -5.0); // Camera position
    vec3 rd = normalize(vec3(uv, 1.0)); // Ray direction
    float t = 0.0; // Raymarching distance
    float maxDist = 100.0; // Maximum raymarching distance

    // Raymarching loop
    for (int i = 0; i < 64; i++) {
        vec3 pos = ro + rd * t;
        float dist = length(pos);

        // Check if we hit the floor plane
        if (pos.y < -0.1) {
            col = vec3(0.5, 0.5, 0.5); // Floor color
            break;
        }

        // Check if we hit the sphere
        if (dist < 1.0) {
            col = vec3(1.0, 0.0, 0.0); // Sphere color
            break;
        }

        // Increase raymarching distance
        t += 0.1;
        if (t > maxDist) {
            break;
        }
    }

    // Add some ambient light
    col += 0.1;

    // Output the final color
    fragColor = vec4(col, 1.0);
}