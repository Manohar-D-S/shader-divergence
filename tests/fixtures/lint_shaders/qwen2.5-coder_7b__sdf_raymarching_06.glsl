// Shadertoy-style GLSL shader for a raymarched torus with simple lighting

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Resolution and time
    vec2 iResolution = iResolution.xy;
    float iTime = iTime;

    // Normalize screen coordinates
    vec2 uv = (fragCoord.xy / iResolution.xy) * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y; // Correct aspect ratio

    // Camera parameters
    vec3 cameraPos = vec3(0.0, 0.0, 5.0);
    vec3 cameraDir = normalize(vec3(uv, -1.0));
    vec3 cameraUp = vec3(0.0, 1.0, 0.0);
    vec3 cameraRight = normalize(cross(cameraDir, cameraUp));
    vec3 cameraUpOrtho = normalize(cross(cameraDir, cameraRight));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;

    // Raymarch loop
    vec3 rayOrigin = cameraPos;
    vec3 rayDir = cameraDir;
    float t = 0.0;
    for (int i = 0; i < 256; i++) {
        vec3 p = rayOrigin + rayDir * t;
        float d = sdTorus(p, vec2(1.0, 0.5));
        if (d < minDist) {
            break;
        }
        t += d * stepSize;
        if (t > maxDist) {
            break;
        }
    }

    // Lighting
    vec3 lightPos = vec3(2.0, 2.0, -2.0);
    vec3 lightDir = normalize(lightPos - rayOrigin);
    float diffuse = max(dot(rayDir, lightDir), 0.0);
    vec3 color = vec3(1.0, 0.5, 0.3) * diffuse;

    // Output color
    fragColor = vec4(color, 1.0);
}

// Torus distance function
float sdTorus(vec3 p, vec2 t) {
    vec2 q = vec2(length(p.xz) - t.x, p.y);
    return length(q) - t.y;
}