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
    // Resolution
    vec2 iResolution = vec2(1280.0, 720.0);
    
    // Time
    float iTime = 0.0; // This will be set by Shadertoy
    
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;
    
    // Scale and offset for the FBM
    float scale = 100.0;
    float offset = 0.0;
    
    // FBM parameters
    float persistence = 0.5;
    float lacunarity = 2.0;
    int octaves = 8;
    
    // Initialize the result
    float noise = 0.0;
    float frequency = 1.0;
    float amplitude = 1.0;
    
    // Calculate FBM
    for (int i = 0; i < octaves; i++) {
        vec2 p = uv * scale * frequency + offset + iTime * 0.1;
        noise += amplitude * _sdiv_hash(floor(dot(p, vec2(12.9898, 78.233))));
        frequency *= lacunarity;
        amplitude *= persistence;
    }
    
    // Normalize the noise
    noise = (noise + 1.0) * 0.5;
    
    // Apply a soft gradient to simulate cloud layers
    vec3 color = vec3(noise);
    color = mix(vec3(1.0, 1.0, 1.0), vec3(0.8, 0.8, 0.8), noise);
    color = mix(vec3(0.8, 0.8, 0.8), vec3(0.6, 0.6, 0.6), noise);
    
    // Output the final color
    fragColor = vec4(color, 1.0);
}