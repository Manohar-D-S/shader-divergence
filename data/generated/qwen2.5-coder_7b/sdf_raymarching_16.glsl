// Raymarched Sphere Over a Plane Shader

// Inputs
uniform vec2 iResolution; // Resolution of the output image
uniform float iTime;      // Time in seconds

// Constants
const float PI = 3.141592653589793;
const float EPSILON = 0.0001;

// Raymarch function
float raymarch(vec3 ro, vec3 rd) {
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 p = ro + rd * t;
        float d = length(p) - 1.0; // Sphere at origin with radius 1
        if (d < EPSILON) break;
        t += d;
    }
    return t;
}

// Scene function
vec3 scene(vec3 p) {
    return vec3(length(p) - 1.0); // Sphere at origin with radius 1
}

// Normal function
vec3 normal(vec3 p) {
    float d = scene(p);
    vec2 e = vec2(EPSILON, 0.0);
    vec3 n = vec3(
        scene(p + e.xyy) - d,
        scene(p + e.yxy) - d,
        scene(p + e.yyx) - d
    ) / e.x;
    return normalize(n);
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, -5.0); // Camera position
    vec3 rd = normalize(vec3(uv, 1.0)); // Ray direction

    float t = raymarch(ro, rd);
    vec3 p = ro + rd * t;
    vec3 n = normal(p);

    // Lighting
    vec3 lightPos = vec3(2.0, 2.0, 2.0);
    vec3 lightDir = normalize(lightPos - p);
    float diffuse = max(dot(n, lightDir), 0.0);

    vec3 color = vec3(1.0, 0.0, 0.0) * diffuse; // Red color

    // Animation
    float anim = sin(iTime * 2.0) * 0.5 + 0.5;
    color *= anim;

    // Output color
    fragColor = vec4(color, 1.0);
}