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
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    uv.y += time * 0.2;

    vec3 col = vec3(0.0);

    float scale = 1.0;
    float total = 0.0;
    float weight = 1.0;

    for (int i = 0; i < 8; i++)
    {
        vec2 p = uv * scale;
        float n = _sdiv_hash(floor(dot(p, vec2(12.9898, 78.233))));
        col += n * weight;
        total += weight;
        scale *= 2.0;
        weight *= 0.5;
    }

    col /= total;
    col = pow(col, vec3(1.0 / 2.2));

    fragColor = vec4(col, 1.0);
}