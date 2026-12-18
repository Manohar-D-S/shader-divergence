void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    uv += vec2(sin(time), cos(time)) * 0.1;

    vec2 p = uv * 10.0;
    vec2 q = floor(p);
    vec2 r = p - q;

    float d = 1.0;
    for (int j = -1; j <= 1; j++)
    {
        for (int i = -1; i <= 1; i++)
        {
            vec2 o = vec2(float(i), float(j));
            vec2 n = o + vec2(sin(q.x + o.x) * 0.3, cos(q.y + o.y) * 0.3);
            vec2 v = r - n;
            float dist = length(v);
            if (dist < d)
            {
                d = dist;
            }
        }
    }

    vec3 col = vec3(0.0);
    if (d < 0.01)
    {
        col = vec3(1.0, 0.8, 0.6);
    }
    else if (d < 0.02)
    {
        col = vec3(0.8, 0.6, 0.4);
    }
    else if (d < 0.03)
    {
        col = vec3(0.6, 0.4, 0.2);
    }

    fragColor = vec4(col, 1.0);
}