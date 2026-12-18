out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Torus parameters
const float torusRadius = 1.0;
const float tubeRadius = 0.3;

// Camera parameters
const vec3 cameraPosition = vec3(0.0, 0.0, 5.0);
const vec3 cameraTarget = vec3(0.0, 0.0, 0.0);
const vec3 cameraUp = vec3(0.0, 1.0, 0.0);

// Light parameters
const vec3 lightPosition = vec3(2.0, 2.0, 2.0);
const vec3 lightColor = vec3(1.0, 1.0, 1.0);

// Utility functions
float length2(vec3 v) {
    return dot(v, v);
}

float length(vec3 v) {
    return sqrt(length2(v));
}

vec3 normalize(vec3 v) {
    return v / length(v);
}

// Raymarch function
float raymarch(vec3 ro, vec3 rd) {
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 p = ro + rd * t;
        float d = length(p.xz) - torusRadius - tubeRadius * cos(atan(p.x, p.z));
        if (d < 0.01) return t;
        t += d;
    }
    return -1.0;
}

// Torus normal function
vec3 torusNormal(vec3 p) {
    float d = length(p.xz) - torusRadius - tubeRadius * cos(atan(p.x, p.z));
    vec3 n = normalize(vec3(p.xz - torusRadius, tubeRadius * sin(atan(p.x, p.z)), 0.0));
    return n;
}

// Main function
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = cameraPosition;
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = raymarch(ro, rd);
    if (t > 0.0) {
        vec3 p = ro + rd * t;
        vec3 n = torusNormal(p);
        vec3 l = normalize(lightPosition - p);
        float diffuse = max(dot(n, l), 0.0);
        vec3 color = vec3(0.5, 0.3, 0.2) * diffuse;
        fragColor = vec4(color, 1.0);
    } else {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}

void main() {
    mainImage(fragColor, fragCoord);
}