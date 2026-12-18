out vec4 fragColor;

uniform vec2 iResolution;
uniform float iTime;

vec3 rayOrigin(vec2 uv) {
    vec2 aspect = iResolution.xy / iResolution.y;
    vec3 camera = vec3(0.0, 0.0, 5.0);
    vec3 forward = normalize(vec3(0.0, 0.0, -1.0));
    vec3 right = normalize(cross(vec3(0.0, 1.0, 0.0), forward));
    vec3 up = normalize(cross(right, forward));
    vec3 screenPoint = camera + forward + right * uv.x * aspect.x + up * uv.y * aspect.y;
    return screenPoint;
}

float sphere(vec3 p, float r) {
    return length(p) - r;
}

float plane(vec3 p) {
    return p.y;
}

float raymarch(vec3 origin, vec3 direction, float maxDist) {
    float t = 0.0;
    for (int i = 0; i < 128; i++) {
        vec3 p = origin + direction * t;
        float d = min(sphere(p, 1.0), plane(p));
        if (d < 0.001) return t;
        if (d > maxDist) return maxDist;
        t += d;
    }
    return maxDist;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy * 2.0 - 1.0;
    vec3 origin = rayOrigin(uv);
    vec3 direction = normalize(vec3(0.0, 0.0, -1.0));
    float maxDist = 100.0;
    float dist = raymarch(origin, direction, maxDist);
    vec3 color = vec3(0.0);
    if (dist < maxDist) {
        vec3 p = origin + direction * dist;
        vec3 normal = normalize(vec3(0.0, 1.0, 0.0));
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);
        color = vec3(1.0) * diffuse;
    }
    fragColor = vec4(color, 1.0);
}