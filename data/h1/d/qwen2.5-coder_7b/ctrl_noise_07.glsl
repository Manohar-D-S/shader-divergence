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
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Normalize to [-1, 1]

    // Time-based domain warping
    float time = iTime * 0.5;
    uv.x += (2.0 * _sdiv_hash(time + uv.y * 10.0) - 1.0) * 0.1;
    uv.y += (2.0 * _sdiv_hash(time + uv.x * 10.0) - 1.0) * 0.1;

    // Marble-like noise
    float scale = 10.0;
    float noise = _sdiv_hash(dot(uv * scale, vec2(12.9898, 78.233)));
    noise = abs(noise * 2.0 - 1.0); // Normalize to [0, 1]

    // Smooth the noise
    float smoothness = 0.5;
    float smoothNoise = mix(noise, fract(noise + smoothness), smoothness);

    // Color based on noise
    vec3 color = vec3(smoothNoise);

    // Slightly darken the edges
    float edge = smoothstep(0.0, 0.1, length(uv));
    color *= 1.0 - edge * 0.5;

    fragColor = vec4(color, 1.0);
}