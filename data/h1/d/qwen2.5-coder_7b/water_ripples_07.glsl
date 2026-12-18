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

    // Time varying pixel color
    vec3 color = vec3(0.0);

    // Ocean wave parameters
    float frequency = 10.0;
    float amplitude = 0.1;
    float speed = 1.0;

    // Calculate the wave height at each pixel
    float waveHeight = amplitude * (2.0 * _sdiv_hash(frequency * uv.x + speed * iTime) - 1.0);

    // Create a gradient effect
    color = vec3(waveHeight * 0.5 + 0.5);

    // Add some noise for a more realistic effect
    float noise = _sdiv_hash(dot(uv, vec2(12.9898, 78.233)));
    color += noise * 0.1;

    // Set the output color
    fragColor = vec4(color, 1.0);
}