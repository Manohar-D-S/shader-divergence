uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
#ifdef GL_ES_VERSION_2_0
precision highp float;
#endif

uniform vec2 iResolution;
uniform float iTime;

float rand(vec2 n) { return _sdiv_hash(floor(dot(n, vec2(12.9898, 4.1414)))); }

float noise(vec2 p) {
    vec2 ip = floor(p);
    vec2 u = fract(p);
    u = u * u * (3.0 - 2.0 * u);

    float res = mix(
        mix(rand(ip), rand(ip + vec2(1.0, 0.0)), u.x),
        mix(rand(ip + vec2(0.0, 1.0)), rand(ip + vec2(1.0, 1.0)), u.x), u.y);
    return res;
}

float fbm(vec2 p) {
    float f = 0.0;
    float a = 0.5;
    vec2 s = vec2(1.0, 1.0);
    for (int i = 0; i < 6; i++) {
        f += a * noise(p * s);
        a *= 0.5;
        s *= 2.0;
    }
    return f;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec2 p = vec2(uv.x * 10.0 + iTime, uv.y * 10.0 + iTime);
    float n = fbm(p);

    vec3 col = vec3(n, n, n);

    fragColor = vec4(col, 1.0);
}