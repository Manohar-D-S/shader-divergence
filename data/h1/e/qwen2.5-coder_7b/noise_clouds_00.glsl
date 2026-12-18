uint _sdiv_pcg(uint v) {
    uint s = v * 747796405u + 2891336453u;
    uint w = ((s >> ((s >> 28u) + 4u)) ^ s) * 277803737u;
    return (w >> 22u) ^ w;
}
float _sdiv_hash(float x) { return float(_sdiv_pcg(floatBitsToUint(x)) >> 8u) / 16777216.0; }
vec2 _sdiv_hash(vec2 x) { return vec2(_sdiv_hash(x.x), _sdiv_hash(x.y)); }
vec3 _sdiv_hash(vec3 x) { return vec3(_sdiv_hash(x.x), _sdiv_hash(x.y), _sdiv_hash(x.z)); }
vec4 _sdiv_hash(vec4 x) { return vec4(_sdiv_hash(x.xy), _sdiv_hash(x.zw)); }
// Shadertoy fragment shader for fractal noise clouds

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based offset to create motion
    float timeOffset = iTime * 0.5;

    // Scale the UV coordinates to create a larger cloud effect
    uv *= 10.0;

    // Add time offset to the UV coordinates to create motion
    uv.x += timeOffset;

    // Fractal noise function to create the cloud effect
    float noise = 0.0;
    float frequency = 1.0;
    float amplitude = 1.0;
    float total = 0.0;

    for (int i = 0; i < 8; i++)
    {
        noise = _sdiv_hash(floor(dot(uv * frequency, vec2(12.9898, 78.233))));
        noise = (noise - 0.5) * amplitude;
        total += noise;
        frequency *= 2.0;
        amplitude *= 0.5;
    }

    // Normalize the total noise value
    total = abs(total) * 0.5;

    // Create a gradient for the cloud effect
    vec3 color = vec3(1.0, 1.0, 1.0) * total;

    // Set the fragment color
    fragColor = vec4(color, 1.0);
}