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

uniform float iTime; // Time in seconds since the start of the animation
uniform vec2 iResolution; // Resolution of the output image

// Function to calculate Voronoi distance
float voronoi(vec2 p) {
    vec2 n = floor(p);
    vec2 f = fract(p);
    float m = 1e9;
    for (int j = -1; j <= 1; j++) {
        for (int i = -1; i <= 1; i++) {
            vec2 g = vec2(i, j);
            vec2 o = g + vec2(
                sqrt(2.0) * (2.0 * _sdiv_hash(floor(iTime + dot(g, vec2(12.9898, 78.233)) * 43758.5453)) - 1.0),
                sqrt(2.0) * (2.0 * _sdiv_hash(floor(iTime + dot(g, vec2(12.9898, 78.233)) * 43758.5453)) - 1.0)
            );
            vec2 d = o - f;
            float r = length(d);
            m = min(m, r);
        }
    }
    return m;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    float v = voronoi(uv * 10.0 + iTime * 0.5);
    vec3 color = vec3(v);

    fragColor = vec4(color, 1.0);
}