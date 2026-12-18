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

float dot2(vec2 a, vec2 b) {
    return a.x * b.x + a.y * b.y;
}

float dot3(vec3 a, vec3 b) {
    return a.x * b.x + a.y * b.y + a.z * b.z;
}

vec3 normalize3(vec3 v) {
    return v / length3(v);
}

// Raymarch functions
float sphere(vec3 p, float r) {
    return length3(p) - r;
}

float box(vec3 p, vec3 b) {
    vec3 d = abs(p) - b;
    return min(max(d.x, max(d.y, d.z)), 0.0) + length(max(d, 0.0));
}

float cube(vec3 p, float s) {
    return box(p, vec3(s));
}

float sdUnion(float a, float b) {
    return min(a, b);
}

float sdIntersection(float a, float b) {
    return max(a, b);
}

float sdDifference(float a, float b) {
    return a - b;
}

float scene(vec3 p) {
    vec3 scale = vec3(2.0);
    vec3 pos = scale * (p - vec3(0.0, 0.0, 0.0));
    pos.x += sin(iTime) * 2.0;
    pos.y += cos(iTime) * 2.0;
    pos.z += tan(iTime) * 2.0;
    return cube(pos, 1.0);
}

vec3 normal(vec3 p) {
    const float h = 0.001;
    vec3 n = vec3(0.0);
    n.x = scene(vec3(p.x + h, p.y, p.z)) - scene(vec3(p.x - h, p.y, p.z));
    n.y = scene(vec3(p.x, p.y + h, p.z)) - scene(vec3(p.x, p.y - h, p.z));
    n.z = scene(vec3(p.x, p.y, p.z + h)) - scene(vec3(p.x, p.y, p.z - h));
    return normalize3(n);
}

// Soft shadow function
float softShadow(vec3 ro, vec3 rd, float k) {
    float res = 1.0;
    float t = 0.01;
    for (int i = 0; i < 64; i++) {
        float h = scene(ro + rd * t);
        if (h < 0.001) return 0.0;
        res = min(res, k * h / t);
        t += h;
    }
    return res;
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    for (int i = 0; i < 128; i++) {
        dist = scene(p);
        if (dist < EPSILON) break;
        p += rd * dist;
        t += dist;
    }

    if (dist < EPSILON) {
        vec3 n = normal(p);
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot3(n, lightDir), 0.0);
        float shadow = softShadow(p, lightDir, 10.0);
        vec3 color = vec3(1.0, 0.5, 0.5) * diffuse * shadow;
        fragColor = vec4(color, 1.0);
    } else {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}