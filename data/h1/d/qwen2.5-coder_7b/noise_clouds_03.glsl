uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based domain warping
    float time = iTime * 0.5;
    uv.x += (2.0 * _sdiv_hash(uv.y * 10.0 + time) - 1.0) * 0.05;
    uv.y += (2.0 * _sdiv_hash(uv.x * 10.0 + time) - 1.0) * 0.05;

    // Domain warping with noise
    float noise = _sdiv_hash(dot(uv, vec2(12.9898, 78.233)));
    uv.x += noise * 0.02;
    uv.y += noise * 0.02;

    // Marble-like pattern
    float marble = (2.0 * _sdiv_hash(uv.x * 10.0 + uv.y * 10.0 + time) - 1.0) * 0.5 + 0.5;
    marble = smoothstep(0.4, 0.6, marble);

    // Color based on marble pattern
    vec3 color = vec3(marble);

    // Output the final color
    fragColor = vec4(color, 1.0);
}