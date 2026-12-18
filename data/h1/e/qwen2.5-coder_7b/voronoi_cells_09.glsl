uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Cellular noise function
float cellular(vec2 uv) {
    vec2 i = floor(uv);
    vec2 f = fract(uv);

    float d = 1.0;
    for (int j = -1; j <= 1; j++) {
        for (int k = -1; k <= 1; k++) {
            vec2 neighbor = vec2(j, k);
            vec2 offset = neighbor + vec2(
                _sdiv_hash(floor(dot(i + neighbor, vec2(12.9898, 78.233)))),
                _sdiv_hash(floor(dot(i + neighbor, vec2(12.9898, 78.233) * 2.0)))
            );
            vec2 p = i + offset - f;
            vec2 dist = abs(p);
            float distLength = length(dist);
            if (distLength < d) {
                d = distLength;
            }
        }
    }
    return d;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0;

    float noise = cellular(uv * 10.0 + iTime * 0.5);
    noise = smoothstep(0.0, 0.1, noise);

    vec3 color = vec3(noise);
    color = mix(color, vec3(1.0, 0.5, 0.0), smoothstep(0.0, 0.1, noise * 10.0));

    fragColor = vec4(color, 1.0);
}