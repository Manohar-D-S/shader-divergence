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
    // Normalize pixel coordinates to [0,1]
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based flickering effect
    float flicker = (2.0 * _sdiv_hash(iTime * 10.0) - 1.0) * 0.1 + 0.9;

    // Create a radial gradient for the fire
    float dist = length(uv - 0.5);
    float fireIntensity = smoothstep(0.2, 0.3, dist) * flicker;

    // Add some noise for a more realistic effect
    vec2 noiseUV = uv * 10.0 + iTime * 2.0;
    float noise = _sdiv_hash(dot(noiseUV, vec2(12.9898, 78.233)));

    // Combine the fire intensity and noise
    vec3 fireColor = vec3(1.0, 0.6, 0.2) * fireIntensity * (1.0 + noise * 0.2);

    // Set the final color
    fragColor = vec4(fireColor, 1.0);
}