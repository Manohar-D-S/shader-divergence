out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to calculate the distance to the torus
float sdTorus(vec3 p, vec2 t) {
    vec2 q = vec2(length(p.xz) - t.x, p.y);
    return length(q) - t.y;
}

// Function to calculate the normal at a point on the torus
vec3 calcNormal(vec3 p) {
    float e = 0.0001;
    vec3 n = vec3(
        sdTorus(vec3(p.x + e, p.y, p.z), vec2(1.0, 0.5)) - sdTorus(vec3(p.x - e, p.y, p.z), vec2(1.0, 0.5)),
        sdTorus(vec3(p.x, p.y + e, p.z), vec2(1.0, 0.5)) - sdTorus(vec3(p.x, p.y - e, p.z), vec2(1.0, 0.5)),
        sdTorus(vec3(p.x, p.y, p.z + e), vec2(1.0, 0.5)) - sdTorus(vec3(p.x, p.y, p.z - e), vec2(1.0, 0.5))
    );
    return normalize(n);
}

// Function to calculate the lighting
vec3 calcLighting(vec3 p, vec3 n, vec3 lightPos) {
    vec3 lightDir = normalize(lightPos - p);
    float diffuse = max(dot(n, lightDir), 0.0);
    vec3 result = vec3(diffuse);
    return result;
}

// Main raymarch function
vec3 raymarch(vec3 ro, vec3 rd) {
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 p = ro + t * rd;
        float d = sdTorus(p, vec2(1.0, 0.5));
        if (d < 0.001) return vec3(t);
        t += d;
    }
    return vec3(-1.0);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, -5.0);
    vec3 rd = normalize(vec3(uv, 1.0));

    vec3 col = vec3(0.0);
    vec3 hit = raymarch(ro, rd);
    if (hit.x > 0.0) {
        vec3 p = ro + hit.x * rd;
        vec3 n = calcNormal(p);
        vec3 lightPos = vec3(2.0, 2.0, 2.0);
        col = calcLighting(p, n, lightPos);
    }

    fragColor = vec4(col, 1.0);
}