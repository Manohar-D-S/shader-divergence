// Cellular Noise with Glowing Edges
// by Qwen

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    vec2 p = uv * 10.0;
    vec2 i = floor(p);
    vec2 f = fract(p);

    vec2 e = vec2(0.5, 0.5);
    vec2 g = e + vec2(0.5, -0.5);
    vec2 h = e + vec2(-0.5, 0.5);
    vec2 k = e + vec2(-0.5, -0.5);

    vec2 a = hash(i);
    vec2 b = hash(i + vec2(1.0, 0.0));
    vec2 c = hash(i + vec2(0.0, 1.0));
    vec2 d = hash(i + vec2(1.0, 1.0));

    vec2 dist = vec2(1000.0);
    dist = min(dist, distance(f, a));
    dist = min(dist, distance(f, b));
    dist = min(dist, distance(f, c));
    dist = min(dist, distance(f, d));

    vec2 dir = normalize(f - hash(i + hash(i)));

    float glow = smoothstep(0.0, 0.01, dist);
    glow = pow(glow, 2.0);

    vec3 color = vec3(1.0, 0.5, 0.0) * glow;

    fragColor = vec4(color, 1.0);
}

vec2 hash(vec2 p)
{
    return fract(sin(vec2(dot(p, vec2(127.1, 311.7)), dot(p, vec2(269.5, 183.3)))) * 43758.5453);
}