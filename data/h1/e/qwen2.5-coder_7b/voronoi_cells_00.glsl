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

    // Scale and center the UV coordinates
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based animation
    float time = iTime * 0.5;

    // Number of Voronoi cells
    int numCells = 100;

    // Distance to the nearest cell center
    float minDist = 1.0;

    // Generate Voronoi cells
    for (int i = 0; i < numCells; i++)
    {
        // Random cell center
        vec2 cellCenter = _sdiv_hash(floor(vec2(float(i), float(i) * 123.456) + time));

        // Distance to the current cell center
        float dist = length(uv - cellCenter);

        // Update the minimum distance
        if (dist < minDist)
        {
            minDist = dist;
        }
    }

    // Color based on the distance to the nearest cell center
    vec3 color = vec3(1.0) - smoothstep(0.0, 0.02, minDist);

    // Output the final color
    fragColor = vec4(color, 1.0);
}