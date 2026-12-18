#ifdef GL_ES_VERSION_2_0
precision mediump float;
#endif

uniform vec2 iResolution;
uniform float iTime;

float map(vec3 p) {
    p = abs(p);
    float d = p.x + p.y + p.z;
    return d - 0.5;
}

float softShadow(vec3 ro, vec3 rd, vec3 pos, float k) {
    float t = 0.0;
    float res = 1.0;
    for (int i = 0; i < 32; i++) {
        vec3 posHit = pos + rd * t;
        float d = map(posHit);
        if (d < 0.001) return 0.0;
        res = min(res, k * d / (t + 0.01));
        t += 0.1;
    }
    return res;
}

vec3 getNormal(vec3 p) {
    vec3 e = vec3(0.001, 0.0, 0.0);
    return vec3(
        map(p + e.xyy) - map(p - e.xyy),
        map(p + e.yxy) - map(p - e.yxy),
        map(p + e.yyx) - map(p - e.yyx)
    ).xyz;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 ro = vec3(0.0, 0.0, -5.0);
    vec3 rd = normalize(vec3(uv, 1.0));

    float t = 0.0;
    vec3 pos = ro;
    vec3 nor = vec3(0.0);
    vec3 col = vec3(0.0);

    for (int i = 0; i < 64; i++) {
        pos = ro + rd * t;
        float d = map(pos);
        if (d < 0.001) {
            nor = getNormal(pos);
            col = vec3(1.0);
            break;
        }
        t += d;
    }

    if (t > 10.0) {
        col = vec3(0.0);
    } else {
        vec3 lightDir = normalize(vec3(1.0, 1.0, 1.0));
        float diff = max(0.0, dot(nor, lightDir));
        col = col * diff;

        vec3 lightPos = vec3(sin(iTime), cos(iTime), 0.0);
        float shadow = softShadow(ro, rd, pos, 0.1);
        col = col * (1.0 - shadow);
    }

    fragColor = vec4(col, 1.0);
}