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

    vec2 hash = fract(g00 * vec2(123.456, 789.012));
    vec2 a00 = hash * hash * (hash * hash * 15.0 + 1.0);
    hash = fract(g01 * vec2(123.456, 789.012));
    vec2 a01 = hash * hash * (hash * hash * 15.0 + 1.0);
    hash = fract(g10 * vec2(123.456, 789.012));
    vec2 a10 = hash * hash * (hash * hash * 15.0 + 1.0);
    hash = fract(g11 * vec2(123.456, 789.012));
    vec2 a11 = hash * hash * (hash * hash * 15.0 + 1.0);

    vec2 d00 = f - g00;
    vec2 d01 = f - g01;
    vec2 d10 = f - g10;
    vec2 d11 = f - g11;

    float dist00 = length(d00) * amplitude;
    float dist01 = length(d01) * amplitude;
    float dist10 = length(d10) * amplitude;
    float dist11 = length(d11) * amplitude;

    float minDist = min(min(dist00, dist01), min(dist10, dist11));

    // Glow effect
    float glow = smoothstep(0.0, 0.05, minDist);
    glow = pow(glow, 2.0);

    // Color
    vec3 color = vec3(1.0, 0.5, 0.0) * glow;

    fragColor = vec4(color, 1.0);
}