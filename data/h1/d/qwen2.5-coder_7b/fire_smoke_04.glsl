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
    
    // Scale UV coordinates to simulate a campfire effect
    uv.x *= 2.0;
    uv.y *= 2.0;
    
    // Add some noise to simulate flickering
    float noise = _sdiv_hash(dot(uv, vec2(12.9898, 78.233)));
    uv += noise * 0.01;
    
    // Calculate the distance from the center
    float dist = length(uv - vec2(0.5, 0.5));
    
    // Create a radial gradient
    float fireIntensity = 1.0 - smoothstep(0.2, 0.4, dist);
    
    // Add some pulsing effect
    fireIntensity += (2.0 * _sdiv_hash(iTime * 2.0 + dist * 10.0) - 1.0) * 0.1;
    
    // Clamp the intensity to simulate fire
    fireIntensity = clamp(fireIntensity, 0.0, 1.0);
    
    // Set the color based on the fire intensity
    vec3 fireColor = vec3(1.0, 0.6, 0.1) * fireIntensity;
    
    // Output the final color
    fragColor = vec4(fireColor, 1.0);
}