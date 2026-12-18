out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the distance to a metaball
float metaball(vec3 p, vec3 center, float radius) {
    return length(p - center) - radius;
}

// Function to calculate the distance to the nearest metaball
float scene(vec3 p) {
    vec3 centers = vec3(0.0, 0.0, 0.0);
    float radius = 0.5;
    float d = metaball(p, centers, radius);
    return d;
}

// Function to calculate the normal at a point
vec3 normal(vec3 p) {
    float e = 0.0001;
    vec3 n = vec3(
        scene(vec3(p.x + e, p.y, p.z)) - scene(vec3(p.x - e, p.y, p.z)),
        scene(vec3(p.x, p.y + e, p.z)) - scene(vec3(p.x, p.y - e, p.z)),
        scene(vec3(p.x, p.y, p.z + e)) - scene(vec3(p.x, p.y, p.z - e))
    );
    return normalize(n);
}

// Raymarch function
vec3 raymarch(vec3 ro, vec3 rd) {
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 p = ro + rd * t;
        float d = scene(p);
        if (d < 0.001) return p;
        t += d;
        if (t > 100.0) break;
    }
    return vec3(0.0);
}

void mainImage() {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    vec3 p = raymarch(ro, rd);
    if (length(p) > 100.0) {
        fragColor = vec4(0.0);
        return;
    }

    vec3 n = normal(p);
    vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
    float diff = max(dot(n, lightDir), 0.0);
    vec3 color = vec3(1.0, 0.5, 0.0) * diff;

    fragColor = vec4(color, 1.0);
}