uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5; // Center the origin at the center of the screen
    uv.x *= iResolution.x / iResolution.y; // Aspect ratio correction

    // Time-based parameters
    float t = iTime * 0.5; // Slightly slower time for smoother effect

    // Interference pattern
    float interference = (2.0 * _sdiv_hash(uv.x * 20.0 + t) - 1.0) * (2.0 * _sdiv_hash(uv.y * 20.0 + t) - 1.0) * 0.5 + 0.5;

    // Color palette
    vec3 color1 = vec3(0.5, 0.0, 0.5); // Purple
    vec3 color2 = vec3(0.0, 0.5, 0.5); // Blue
    vec3 color3 = vec3(0.5, 0.5, 0.0); // Yellow
    vec3 color4 = vec3(0.0, 0.0, 0.5); // Dark blue

    // Interpolate between colors based on interference
    vec3 color = mix(mix(color1, color2, interference), mix(color3, color4, interference), interference);

    // Slight noise to add depth
    float noise = _sdiv_hash(dot(uv * 100.0, vec2(12.9898, 78.233)));
    color += noise * 0.1;

    // Final output
    fragColor = vec4(color, 1.0);
}