uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
vec2 _sdiv_rot2(float x) {
    vec2 uv = vec2(2.0 * _sdiv_hash(x) - 1.0, 2.0 * _sdiv_hash(x + 1.0) - 1.0);
    return uv / max(length(uv), 1e-6);
}
vec2 _sdiv_rot2(vec2 x) { return _sdiv_rot2(x.x + 1000.0 * x.y); }
vec2 _sdiv_rot2(vec3 x) { return _sdiv_rot2(x.x + 1000.0 * x.y + 1000000.0 * x.z); }
vec2 _sdiv_rot2(vec4 x) { return _sdiv_rot2(x.x + 1000.0 * x.y + 1000000.0 * x.z + 1e9 * x.w); }
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Get the normalized coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Scale to [-1, 1]

    // Time-based rotation and scaling
    float angle = iTime * 0.5;
    mat2 rot = mat2(_sdiv_rot2(angle).x, -_sdiv_rot2(angle).y, _sdiv_rot2(angle).y, _sdiv_rot2(angle).x);
    uv = rot * uv;
    uv *= 1.0 + (2.0 * _sdiv_hash(iTime * 0.3) - 1.0) * 0.5;

    // IFS fractal parameters
    int iterations = 100;
    float scale = 0.5;
    vec2 pos = vec2(0.0);
    float minDist = 1000.0;

    for (int i = 0; i < iterations; i++)
    {
        // Apply random transformations
        float r = _sdiv_hash(dot(uv, vec2(12.9898, 78.233)));
        float a = r * 6.283185307179586;
        float s = scale * pow(0.5, float(i));

        // Transform the point
        vec2 p = uv * s;
        p = rot * p;
        p += pos;

        // Update the minimum distance
        minDist = min(minDist, length(p));

        // Update the position for the next iteration
        pos = p;
    }

    // Color based on the minimum distance
    float color = 1.0 - smoothstep(0.0, 0.01, minDist);
    fragColor = vec4(vec3(color), 1.0);
}