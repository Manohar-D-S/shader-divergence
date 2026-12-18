void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float time = iTime * 0.5;
    float scale = 1.0 + sin(time) * 0.2;

    vec3 col = vec3(0.0);
    float t = 0.0;
    float d = 0.0;

    for (int i = 0; i < 64; i++)
    {
        vec3 p = ro + rd * t;
        float d1 = length(p.xz) - 1.0;
        float d2 = p.y - 0.5;
        d = min(d1, d2);
        if (d < 0.01) break;
        t += d * 0.5;
    }

    if (d < 0.01)
    {
        vec3 p = ro + rd * t;
        vec3 n = normalize(vec3(p.xz - 1.0, p.y - 0.5));
        vec3 light = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(n, light), 0.0);
        col = vec3(0.8, 0.2, 0.2) * diffuse;
    }

    fragColor = vec4(col, 1.0);
}