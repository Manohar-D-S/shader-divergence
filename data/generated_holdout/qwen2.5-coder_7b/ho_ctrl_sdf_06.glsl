void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float d = 0.0;
    vec3 p = vec3(0.0);
    vec3 n = vec3(0.0);
    vec3 col = vec3(0.0);

    for (int i = 0; i < 64; i++)
    {
        p = ro + rd * t;
        d = length(p) - 1.0;
        if (d < 0.001) break;
        t += d;
    }

    if (t < 100.0)
    {
        p = ro + rd * t;
        n = normalize(vec3(p.x, p.y, p.z) - vec3(0.0, 0.0, 1.0));
        vec3 light = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(n, light), 0.0);
        col = vec3(1.0, 0.5, 0.0) * diffuse;
    }

    fragColor = vec4(col, 1.0);
}