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
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Generate random points
    vec2 p = uv * 10.0 + time;
    vec2 q = floor(p);
    vec2 r = p - q;

    // Calculate Voronoi distance
    float minDist = 1.0;
    for (int x = -1; x <= 1; x++) {
        for (int y = -1; y <= 1; y++) {
            vec2 offset = vec2(float(x), float(y));
            vec2 point = q + offset + _sdiv_hash(floor(q.x * 12.9898 + q.y * 78.233));
            vec2 diff = point - p;
            float dist = length(diff);
            minDist = min(minDist, dist);
        }
    }

    // Crystal-like effect
    float crystal = smoothstep(0.0, 0.1, minDist);
    crystal = pow(crystal, 2.0);

    // Color
    vec3 color = vec3(crystal, crystal * 0.5, crystal * 0.3);

    // Output the final color
    fragColor = vec4(color, 1.0);
}