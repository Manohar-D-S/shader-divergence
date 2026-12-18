void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Cellular noise parameters
    float frequency = 10.0;
    float amplitude = 0.5;

    // Cellular noise function
    vec2 p = uv * frequency;
    vec2 i = floor(p);
    vec2 f = fract(p);

    vec2 g00 = i + vec2(0.0, 0.0);
    vec2 g01 = i + vec2(0.0, 1.0);
    vec2 g10 = i + vec2(1.0, 0.0);
    vec2 g11 = i + vec2(1.0, 1.0);

    vec2 hash = vec2(hash1(g00), hash1(g01));
    vec2 hash2 = vec2(hash1(g10), hash1(g11));

    vec2 a = hash + f * (hash2 - hash);
    vec2 b = hash2 + f * (hash - hash2);

    vec2 d0 = distance(f, a);
    vec2 d1 = distance(f, b);

    float d = min(d0.x, d1.x);
    d = min(d, d0.y);
    d = min(d, d1.y);

    // Edge glow
    float glow = smoothstep(0.0, 0.01, d) - smoothstep(0.01, 0.02, d);

    // Color
    vec3 color = vec3(1.0, 0.5, 0.0) * glow;

    // Output
    fragColor = vec4(color, 1.0);
}

// Simple hash function
float hash1(vec2 p)
{
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}