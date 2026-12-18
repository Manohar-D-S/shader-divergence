// Shadertoy-style GLSL shader for raymarched sphere over a plane
// Inputs: iTime, iResolution
// Outputs: Fragment color

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized screen coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Convert to [-1, 1] range

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.001;
    float stepSize = 0.01;
    int maxSteps = 128;

    // Raymarch loop
    float t = 0.0;
    for (int i = 0; i < maxSteps; i++) {
        vec3 p = cameraPos + cameraDir * t;
        float d = sphere(p, vec3(0.0, 0.0, 0.0), 1.0);
        if (d < minDist) {
            break;
        }
        t += stepSize * d;
        if (t > maxDist) {
            break;
        }
    }

    // Calculate the final color
    vec3 color = vec3(0.0);
    if (t < maxDist) {
        // Sphere hit
        color = vec3(1.0, 0.0, 0.0); // Red color for the sphere
    } else {
        // Plane hit
        color = vec3(0.0, 1.0, 0.0); // Green color for the plane
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Sphere distance function
float sphere(vec3 p, vec3 center, float radius) {
    return length(p - center) - radius;
}