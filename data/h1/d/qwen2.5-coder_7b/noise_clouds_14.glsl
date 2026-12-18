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
    vec3 col = vec3(0.0);

    // Scale and offset the UV coordinates to create a repeating pattern
    uv *= 10.0;
    uv += iTime * 0.5;

    // Add some noise to create a more organic look
    float noise = _sdiv_hash(dot(uv, vec2(12.9898, 78.233)));

    // Create a sine wave pattern to simulate the movement of the clouds
    float wave = (2.0 * _sdiv_hash(uv.x * 10.0 + uv.y * 5.0 + iTime * 2.0) - 1.0) * 0.5 + 0.5;

    // Combine the noise and wave to create the final color
    col = vec3(noise * wave);

    // Scale the color to make it more visible
    col *= 2.0;

    // Clamp the color to ensure it stays within the valid range
    col = clamp(col, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}