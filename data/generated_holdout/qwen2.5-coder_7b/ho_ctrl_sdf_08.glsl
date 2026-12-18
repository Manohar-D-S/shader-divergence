void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Resolution and time
    vec2 iResolution = vec2(800.0, 600.0);
    float iTime = 0.0; // This should be updated in your application

    // Normalize pixel coordinates to [-1, 1]
    vec2 uv = (fragCoord.xy / iResolution.xy) * 2.0 - 1.0;

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.5, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));
    vec3 cameraRight = normalize(cross(cameraDir, vec3(0.0, 1.0, 0.0)));
    vec3 cameraUp = cross(cameraRight, cameraDir);

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;
    float t = 0.0;

    // Raymarch loop
    for (int i = 0; i < 128; i++) {
        vec3 p = cameraPos + cameraDir * t;
        float d = sphere(p, vec3(0.0, 0.5, 0.0), 0.5); // Sphere at (0, 0.5, 0) with radius 0.5
        if (d < minDist) {
            break;
        }
        t += d * stepSize;
        if (t > maxDist) {
            break;
        }
    }

    // Calculate color
    vec3 color = vec3(0.0);
    if (t < maxDist) {
        vec3 normal = normalize(sphereNormal(cameraPos + cameraDir * t, vec3(0.0, 0.5, 0.0), 0.5));
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);
        color = vec3(1.0, 0.5, 0.5) * diffuse;
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Sphere function
float sphere(vec3 p, vec3 center, float radius) {
    return length(p - center) - radius;
}

// Sphere normal function
vec3 sphereNormal(vec3 p, vec3 center, float radius) {
    return normalize(p - center);
}