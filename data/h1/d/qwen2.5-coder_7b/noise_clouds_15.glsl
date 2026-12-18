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

    // Time-based animation
    float time = iTime * 0.5;

    // Domain warping parameters
    float scale = 10.0;
    float frequency = 10.0;
    float amplitude = 0.1;

    // Domain warping
    vec2 warpedUv = uv * scale;
    warpedUv.x += (2.0 * _sdiv_hash(warpedUv.y * frequency + time) - 1.0) * amplitude;
    warpedUv.y += (2.0 * _sdiv_hash(warpedUv.x * frequency + time) - 1.0) * amplitude;

    // Marble-like noise
    vec3 noise = _sdiv_hash(vec3(dot(warpedUv, vec2(12.9898, 78.233)), dot(warpedUv, vec2(45.5432, 123.456)), dot(warpedUv, vec2(123.456, 45.5432))));

    // Color manipulation
    vec3 color = noise;
    color = mix(color, vec3(0.8, 0.6, 0.4), abs((2.0 * _sdiv_hash(time * 2.0) - 1.0)));

    // Output the final color
    fragColor = vec4(color, 1.0);
}