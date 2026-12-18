out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the distance to a point in space
float sdBox(vec3 p, vec3 size) {
    vec3 d = abs(p) - size;
    return length(max(d, 0.0)) + min(max(d.x, max(d.y, d.z)), 0.0);
}

// Function to calculate the distance to the scene
float scene(vec3 p) {
    vec3 boxSize = vec3(1.0);
    return sdBox(p, boxSize);
}

// Function to calculate the normal at a point
vec3 normal(vec3 p) {
    const float eps = 0.001;
    return normalize(vec3(
        scene(p + vec3(eps, 0.0, 0.0)) - scene(p - vec3(eps, 0.0, 0.0)),
        scene(p + vec3(0.0, eps, 0.0)) - scene(p - vec3(0.0, eps, 0.0)),
        scene(p + vec3(0.0, 0.0, eps)) - scene(p - vec3(0.0, 0.0, eps))
    ));
}

// Function to calculate soft shadow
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

void mainImage() {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));
    vec3 col = vec3(0.0);

    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 p = ro + rd * t;
        float d = scene(p);
        if (d < 0.001) {
            vec3 n = normal(p);
            vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
            float diffuse = max(dot(n, lightDir), 0.0);
            float shadow = softShadow(p, lightDir, 10.0);
            col += vec3(1.0, 0.5, 0.3) * diffuse * shadow;
            break;
        }
        t += d;
    }

    fragColor = vec4(col, 1.0);
}