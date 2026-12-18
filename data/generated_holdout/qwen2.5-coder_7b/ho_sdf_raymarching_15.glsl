// Shadertoy Raymarched Metaballs Shader

// iTime: Shadertoy's built-in time variable
// iResolution: Shadertoy's built-in resolution variable

float sdSphere(vec3 p, float r) {
    return length(p) - r;
}

float sdUnion(float a, float b) {
    return min(a, b);
}

float metaball(vec3 p, vec3 c, float r) {
    return sdSphere(p - c, r);
}

float scene(vec3 p) {
    vec3 c1 = vec3(0.0, 0.0, 0.0);
    vec3 c2 = vec3(0.5, 0.5, 0.5);
    float r1 = 0.5 + sin(iTime) * 0.25;
    float r2 = 0.5 - sin(iTime) * 0.25;
    return sdUnion(metaball(p, c1, r1), metaball(p, c2, r2));
}

vec3 normal(vec3 p) {
    float h = 0.001;
    vec3 n = vec3(
        scene(vec3(p.x + h, p.y, p.z)) - scene(vec3(p.x - h, p.y, p.z)),
        scene(vec3(p.x, p.y + h, p.z)) - scene(vec3(p.x, p.y - h, p.z)),
        scene(vec3(p.x, p.y, p.z + h)) - scene(vec3(p.x, p.y, p.z - h))
    );
    return normalize(n);
}

vec3 raymarch(vec3 ro, vec3 rd) {
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 p = ro + rd * t;
        float d = scene(p);
        if (d < 0.001) return p;
        t += d;
    }
    return vec3(0.0);
}

vec3 color(vec3 p) {
    vec3 n = normal(p);
    vec3 light = normalize(vec3(1.0, 1.0, -1.0));
    float diffuse = max(dot(n, light), 0.0);
    vec3 col = vec3(1.0, 0.5, 0.0) * diffuse;
    return col;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;
    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));
    vec3 p = raymarch(ro, rd);
    vec3 col = vec3(0.0);
    if (length(p) < 1000.0) {
        col = color(p);
    }
    fragColor = vec4(col, 1.0);
}