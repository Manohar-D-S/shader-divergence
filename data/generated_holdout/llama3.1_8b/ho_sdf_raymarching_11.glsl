#ifdef GL_ES_VERSION_2_0
precision highp float;
#endif

uniform vec2 iResolution;
uniform float iTime;

float rand(vec2 n) { return fract(sin(dot(n, vec2(12.9898, 4.1414))) * 43758.5453); }

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    float a = rand(i);
    float b = rand(i + vec2(1.0, 0.0));
    float c = rand(i + vec2(0.0, 1.0));
    float d = rand(i + vec2(1.0, 1.0));

    return mix(a, b, f.x) + (c - a)*f.y*(1.0 - f.x) + (d - b)*f.x*f.y;
}

float metaball(vec3 p, vec3 q, float r) {
    return length(p - q) - r;
}

float scene(vec3 p) {
    float d = 1e10;
    for (int i = 0; i < 10; i++) {
        vec3 q = vec3(sin(iTime + i) * 2.0 + 0.5, cos(iTime + i) * 2.0 + 0.5, 0.0);
        d = min(d, metaball(p, q, 0.1));
    }
    return d;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);
    vec3 ro = vec3(0.0);
    vec3 rd = normalize(vec3(uv, 1.0));

    float d = 0.0;
    for (int i = 0; i < 64; i++) {
        vec3 p = ro + rd * d;
        float dS = scene(p);
        if (dS < 0.001) {
            break;
        }
        d += dS;
    }

    col = vec3(0.0);
    if (d < 64.0) {
        col = vec3(1.0);
    }

    fragColor = vec4(col, 1.0);
}