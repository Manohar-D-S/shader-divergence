out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Constants
const float PI = 3.141592653589793;
const float EPSILON = 0.0001;

// Utility functions
float length2(vec2 v) {
    return v.x * v.x + v.y * v.y;
}

float length3(vec3 v) {
    return v.x * v.x + v.y * v.y + v.z * v.z;
}

vec3 normalize(vec3 v) {
    float len = length3(v);
    if (len < EPSILON) return vec3(0.0);
    return v / len;
}

// Raymarch functions
float sphere(vec3 p, float r) {
    return length3(p) - r;
}

float box(vec3 p, vec3 b) {
    vec3 d = abs(p) - b;
    return length3(max(d, vec3(0.0))) + min(max(d.x, max(d.y, d.z)), 0.0);
}

float cube(vec3 p, float s) {
    return box(p, vec3(s));
}

float scene(vec3 p) {
    float dist = 1e10;
    dist = min(dist, sphere(p, 1.0));
    dist = min(dist, cube(p - vec3(0.0, 0.0, 2.0), 1.0));
    dist = min(dist, cube(p - vec3(0.0, 0.0, -2.0), 1.0));
    return dist;
}

vec3 normal(vec3 p) {
    vec3 n = vec3(0.0);
    float d = scene(p);
    for (int i = 0; i < 3; i++) {
        n[i] = scene(vec3(p.x + EPSILON, p.y, p.z)) - scene(vec3(p.x - EPSILON, p.y, p.z));
        n[i] += scene(vec3(p.x, p.y + EPSILON, p.z)) - scene(vec3(p.x, p.y - EPSILON, p.z));
        n[i] += scene(vec3(p.x, p.y, p.z + EPSILON)) - scene(vec3(p.x, p.y, p.z - EPSILON));
    }
    return normalize(n);
}

// Soft shadow function
float softShadow(vec3 ro, vec3 rd, float k) {
    float res = 1.0;
    float t = 0.01;
    for (int i = 0; i < 64; i++) {
        float d = scene(ro + rd * t);
        if (d < EPSILON) return 0.0;
        res = min(res, k * d / t);
        t += d;
    }
    return res;
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    vec3 col = vec3(0.0);
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        float d = scene(ro + rd * t);
        if (d < EPSILON) break;
        t += d;
    }

    if (t < 1e10) {
        vec3 p = ro + rd * t;
        vec3 n = normal(p);
        vec3 light = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(n, light), 0.0);
        float shadow = softShadow(p, light, 10.0);
        col = vec3(1.0, 0.5, 0.5) * diffuse * shadow;
    }

    fragColor = vec4(col, 1.0);
}