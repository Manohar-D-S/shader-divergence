void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec2 p = uv * scale;
    vec2 q = p;
    vec2 r = p;
    vec2 s = p;

    float d = 1000.0;

    for (int i = 0; i < 8; i++)
    {
        float angle = float(i) * 0.25 * 3.14159265359;
        vec2 offset = vec2(cos(angle), sin(angle)) * time;
        vec2 v = p - offset;
        float len = length(v);
        if (len < d)
        {
            d = len;
            q = v;
        }
    }

    for (int i = 0; i < 8; i++)
    {
        float angle = float(i) * 0.25 * 3.14159265359;
        vec2 offset = vec2(cos(angle), sin(angle)) * time * 0.5;
        vec2 v = p - offset;
        float len = length(v);
        if (len < d)
        {
            d = len;
            r = v;
        }
    }

    for (int i = 0; i < 8; i++)
    {
        float angle = float(i) * 0.25 * 3.14159265359;
        vec2 offset = vec2(cos(angle), sin(angle)) * time * 0.25;
        vec2 v = p - offset;
        float len = length(v);
        if (len < d)
        {
            d = len;
            s = v;
        }
    }

    vec3 color = vec3(0.0);
    color += smoothstep(0.0, 0.01, abs(q.x)) * vec3(1.0, 0.0, 0.0);
    color += smoothstep(0.0, 0.01, abs(q.y)) * vec3(0.0, 1.0, 0.0);
    color += smoothstep(0.0, 0.01, abs(r.x)) * vec3(0.0, 0.0, 1.0);
    color += smoothstep(0.0, 0.01, abs(r.y)) * vec3(1.0, 1.0, 0.0);
    color += smoothstep(0.0, 0.01, abs(s.x)) * vec3(1.0, 0.0, 1.0);
    color += smoothstep(0.0, 0.01, abs(s.y)) * vec3(0.0, 1.0, 1.0);

    fragColor = vec4(color, 1.0);
}