void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Convert to [-1, 1] range

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;

    // Raymarch loop
    float t = 0.0;
    for (int i = 0; i < 256; i++) {
        vec3 pos = cameraPos + cameraDir * t;
        float dist = sphere(pos);

        if (dist < minDist) {
            break;
        }

        t += dist * stepSize;
        if (t > maxDist) {
            break;
        }
    }

    // Calculate the color
    vec3 color = vec3(0.0);
    if (t < maxDist) {
        // Calculate normal
        vec3 normal = normalize(grad(pos));

        // Ambient light
        float ambient = 0.1;

        // Diffuse light
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);

        // Specular light
        vec3 viewDir = normalize(-cameraDir);
        vec3 reflectDir = reflect(-lightDir, normal);
        float specular = pow(max(dot(viewDir, reflectDir), 0.0), 32.0);

        // Final color
        color = vec3(0.8, 0.3, 0.3) * (ambient + diffuse + specular);
    }

    // Output the final color
    fragColor = vec4(color, 1.0);
}

// Sphere function
float sphere(vec3 pos) {
    return length(pos) - 1.0;
}

// Gradient function
vec3 grad(vec3 pos) {
    float h = 0.0001;
    return vec3(
        sphere(vec3(pos.x + h, pos.y, pos.z)) - sphere(vec3(pos.x - h, pos.y, pos.z)),
        sphere(vec3(pos.x, pos.y + h, pos.z)) - sphere(vec3(pos.x, pos.y - h, pos.z)),
        sphere(vec3(pos.x, pos.y, pos.z + h)) - sphere(vec3(pos.x, pos.y, pos.z - h))
    ) / (2.0 * h);
}