uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
uniform float iTime; // Time in seconds
uniform vec2 iResolution; // Resolution of the screen

// Simple noise function
float noise(vec2 p) {
    return _sdiv_hash(floor(dot(p, vec2(12.9898, 78.233))));
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.y = 1.0 - uv.y; // Flip the Y coordinate

    // Time-based flickering effect
    float flicker = noise(vec2(iTime * 0.1, uv.x * 10.0)) * 0.5 + 0.5;

    // Color of the campfire
    vec3 color = vec3(1.0, 0.6, 0.2) * flicker;

    // Add some glow around the edges
    float glow = smoothstep(0.9, 1.0, length(uv - vec2(0.5, 0.5)));
    color += vec3(1.0, 0.8, 0.4) * glow * 0.5;

    fragColor = vec4(color, 1.0);
}