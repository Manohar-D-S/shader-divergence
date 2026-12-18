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
    vec2 uv = fragCoord / iResolution.xy;

    // Time-based cellular noise parameters
    float time = iTime * 0.5;
    vec2 scale = vec2(10.0, 10.0);

    // Cellular noise calculation
    vec2 p = uv * scale;
    vec2 i = floor(p);
    vec2 f = fract(p);

    vec2 d = vec2(1.0);
    for (int j = -1; j <= 1; j++)
    {
        for (int k = -1; k <= 1; k++)
        {
            vec2 neighbor = vec2(j, k);
            vec2 offset = neighbor + _sdiv_hash(dot(i + neighbor, vec2(12.9898, 78.233)));
            vec2 dist = f - offset;
            dist = abs(dist) - 0.5;
            float distLength = length(dist);
            if (distLength < d.x)
            {
                d = dist;
            }
        }
    }

    // Calculate the final color
    vec3 color = vec3(0.0);
    color += 0.5 + 0.5 * (2.0 * _sdiv_hash(time + d.x * 100.0) - 1.0);
    color = clamp(color, 0.0, 1.0);

    // Glow effect
    float glow = 1.0 - smoothstep(0.0, 0.1, d.x);
    color *= glow;

    // Output the final color
    fragColor = vec4(color, 1.0);
}