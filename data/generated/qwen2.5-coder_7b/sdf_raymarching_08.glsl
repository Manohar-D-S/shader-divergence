out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Raymarch settings
const float MAX_DIST = 100.0;
const float MIN_DIST = 0.001;
const int MAX_ITER = 128;

// Plane equation: z = 0
float plane(vec3 p) {
    return p.z;
}

// Sphere equation: (x - cx)^2 + (y - cy)^2 + (z - cz)^2 = r^2
float sphere(vec3 p, vec3 center, float radius) {
    return length(p - center) - radius;
}

// Distance function to combine multiple objects
float dist(vec3 p) {
    vec3 center = vec3(0.0, 0.0, 1.0); // Sphere center
    float radius = 0.5; // Sphere radius
    return min(sphere(p, center, radius), plane(p));
}

// Raymarch function
float raymarch(vec3 ro, vec3 rd) {
    float t = MIN_DIST;
    for (int i = 0; i < MAX_ITER; i++) {
        vec3 p = ro + t * rd;
        float d = dist(p);
        if (d < MIN_DIST) return t;
        t += d;
        if (t > MAX_DIST) break;
    }
    return MAX_DIST;
}

// Normal calculation
vec3 normal(vec3 p) {
    float h = 0.0001;
    return normalize(vec3(
        dist(vec3(p.x + h, p.y, p.z)) - dist(vec3(p.x - h, p.y, p.z)),
        dist(vec3(p.x, p.y + h, p.z)) - dist(vec3(p.x, p.y - h, p.z)),
        dist(vec3(p.x, p.y, p.z + h)) - dist(vec3(p.x, p.y, p.z - h))
    ));
}

// Main function
void mainImage() {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, -5.0); // Camera position
    vec3 rd = normalize(vec3(uv, 1.0)); // Ray direction

    float t = raymarch(ro, rd);
    vec3 p = ro + t * rd;
    vec3 n = normal(p);

    // Lighting
    vec3 lightPos = vec3(2.0, 2.0, 2.0);
    vec3 lightDir = normalize(lightPos - p);
    float diffuse = max(dot(n, lightDir), 0.0);

    // Color
    vec3 color = vec3(0.5, 0.5, 0.5) * diffuse;

    // Fog
    float fog = smoothstep(0.0, 1.0, t / MAX_DIST);
    color = mix(color, vec3(0.1, 0.1, 0.1), fog);

    fragColor = vec4(color, 1.0);
}

void main() {
    mainImage();
}