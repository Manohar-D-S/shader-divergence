// Main shader for raymarched rotating cube with soft shadows

// Uniforms
uniform vec2 iResolution; // resolution of the current screen, in pixels
uniform float iTime; // shader playback time in seconds

// Constants
const float PI = 3.14159265359;
const int MAX_STEPS = 64;
const float MIN_DIST = 0.01;
const float MAX_DIST = 100.0;

// Raymarching function
float raymarch(vec3 ro, vec3 rd, float fov, out int hit) {
    float depth = 0.0;
    for (int i = 0; i < MAX_STEPS; i++) {
        vec3 p = ro + rd * depth;
        float dist = length(p);
        if (dist > MAX_DIST) {
            hit = -1;
            return MAX_DIST;
        }
        if (dist < MIN_DIST) {
            hit = 1;
            return depth;
        }
        depth += dist;
    }
    hit = -1;
    return MAX_DIST;
}

// Soft shadow function
float softShadow(vec3 ro, vec3 rd, float minDist, float maxDist, float bias) {
    float res = 1.0;
    for (int i = 0; i < 10; i++) {
        float dist = raymarch(ro, rd, 1.0, 0);
        if (dist < maxDist) {
            res = min(res, (dist - minDist) / bias);
        }
    }
    return res;
}

// Cube geometry
vec3 cube(vec3 p) {
    p = abs(p);
    if (p.x > p.y && p.x > p.z) {
        return vec3(p.x - 1.0, 0.0, 0.0);
    } else if (p.y > p.x && p.y > p.z) {
        return vec3(0.0, p.y - 1.0, 0.0);
    } else {
        return vec3(0.0, 0.0, p.z - 1.0);
    }
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord / iResolution.xy;

    // Rotate cube
    float angle = iTime * 0.1;
    vec3 ro = vec3(sin(angle), cos(angle), 0.0);
    vec3 rd = normalize(vec3(uv * 2.0 - 1.0, 1.0));

    // Raymarch
    int hit;
    float dist = raymarch(ro, rd, 1.0, hit);
    if (hit == -1) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }

    // Lighting
    vec3 p = ro + rd * dist;
    vec3 n = cube(p);
    float diffuse = max(0.0, dot(n, rd));
    vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
    float softShad = softShadow(ro, rd, 0.01, 100.0, 0.1);
    float spec = pow(max(0.0, dot(n, lightDir)), 16.0);
    vec3 col = vec3(diffuse * 0.5 + spec * 0.5, diffuse * 0.5 + spec * 0.5, diffuse * 0.5 + spec * 0.5);
    col *= softShad;

    // Output
    fragColor = vec4(col, 1.0);
}