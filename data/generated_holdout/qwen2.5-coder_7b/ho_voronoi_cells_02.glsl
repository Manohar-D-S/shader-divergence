void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    vec2 p = uv;
    float d = 0.0;
    float m = 1.0;

    for (int i = 0; i < 4; i++)
    {
        vec2 q = p + vec2(sin(time + float(i) * 2.0), cos(time + float(i) * 2.0)) * 0.5;
        vec2 r = q - floor(q);
        vec2 s = abs(r - 0.5);
        float t = min(max(s.x, s.y), 1.0);
        float u = length(r) - 0.5;
        float v = step(t, u) * t + step(u, t) * u;
        float w = step(v, m) * v + step(m, v) * m;
        m = min(m, w);
    }

    fragColor = vec4(vec3(m), 1.0);
}