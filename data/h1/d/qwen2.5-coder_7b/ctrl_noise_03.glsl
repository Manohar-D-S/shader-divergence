uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]

    // Time-based domain warping
    float t = iTime * 0.5;
    uv.x += (2.0 * _sdiv_hash(uv.y * 10.0 + t) - 1.0) * 0.1;
    uv.y += (2.0 * _sdiv_hash(uv.x * 10.0 + t) - 1.0) * 0.1;

    // Marble-like noise
    float noise = 0.0;
    float scale = 10.0;
    float frequency = 1.0;
    float amplitude = 1.0;

    for (int i = 0; i < 8; i++) {
        noise += amplitude * _sdiv_hash(dot(uv * frequency, vec2(12.9898, 78.233)));
        frequency *= 2.0;
        amplitude *= 0.5;
    }

    // Normalize noise
    noise = (noise - 0.5) * 2.0;

    // Color mapping
    vec3 color = vec3(noise * 0.5 + 0.5);
    color = pow(color, vec3(1.0 / 2.2)); // Gamma correction

    fragColor = vec4(color, 1.0);
}