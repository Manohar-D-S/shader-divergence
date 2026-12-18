// Raymarched Blobby Metaball Scene
// by Qwen (Alibaba Cloud)

// Define the mainImage function as required by Shadertoy
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Resolution and time
    vec2 iResolution = vec2(800.0, 600.0);
    float iTime = iGlobalTime;

    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Camera parameters
    vec3 camPos = vec3(0.0, 0.0, 5.0);
    vec3 camDir = normalize(vec3(uv, -1.0));
    vec3 camUp = vec3(0.0, 1.0, 0.0);
    vec3 camRight = normalize(cross(camDir, camUp));

    // Raymarch parameters
    float maxDist = 100.0;
    float minDist = 0.01;
    float stepSize = 0.01;

    // Raymarch loop
    vec3 rayPos = camPos;
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        float d = scene(rayPos);
        if (d < minDist) break;
        rayPos += camDir * d;
        t += d;
        if (t > maxDist) break;
    }

    // Ambient occlusion
    float ao = 0.0;
    for (int i = 0; i < 8; i++) {
        vec3 aoDir = normalize(vec3(rand(vec2(i, 0)), rand(vec2(0, i)), rand(vec2(i, i))));
        ao += max(0.0, dot(rayDir, aoDir));
    }
    ao /= 8.0;

    // Color
    vec3 col = vec3(0.0);
    if (t < maxDist) {
        vec3 normal = normal(rayPos);
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(0.0, dot(normal, lightDir));
        col = vec3(1.0, 0.5, 0.2) * diffuse * ao;
    }

    // Post-processing
    col = pow(col, vec3(1.0 / 2.2));
    col *= 1.0 - uv.y * 0.2;

    // Output color
    fragColor = vec4(col, 1.0);
}

// Scene function
float scene(vec3 p) {
    float d = length(p) - 1.0;
    d = min(d, sphere(p - vec3(2.0, 0.0, 0.0), 0.5));
    d = min(d, sphere(p + vec3(2.0, 0.0, 0.0), 0.5));
    d = min(d, sphere(p - vec3(0.0, 2.0, 0.0), 0.5));
    d = min(d, sphere(p + vec3(0.0, 2.0, 0.0), 0.5));
    return d;
}

// Sphere function
float sphere(vec3 p, float r) {
    return length(p) - r;
}

// Normal function
vec3 normal(vec3 p) {
    float h = 0.001;
    vec3 n = vec3(
        scene(vec3(p.x + h, p.y, p.z)) - scene(vec3(p.x - h, p.y, p.z)),
        scene(vec3(p.x, p.y + h, p.z)) - scene(vec3(p.x, p.y - h, p.z)),
        scene(vec3(p.x, p.y, p.z + h)) - scene(vec3(p.x, p.y, p.z - h))
    );
    return normalize(n);
}

// Random function
float rand(vec2 co) {
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}