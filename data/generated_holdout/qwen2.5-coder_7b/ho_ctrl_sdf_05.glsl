void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float dist = 0.0;
    vec3 col = vec3(0.0);

    for(int i = 0; i < 64; i++)
    {
        vec3 p = ro + rd * t;
        dist = length(p) - 1.0;
        if(dist < 0.01) break;
        t += dist * 0.5;
    }

    if(t < 100.0)
    {
        vec3 n = normalize(vec3(t, t, t));
        vec3 light = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(n, light), 0.0);
        vec3 shadow = vec3(0.0);
        vec3 p = ro + rd * t;
        for(int i = 0; i < 32; i++)
        {
            vec3 q = p + light * 0.1 * float(i);
            float d = length(q) - 1.0;
            if(d < 0.01)
            {
                shadow += vec3(0.5);
                break;
            }
        }
        col = vec3(diffuse) * shadow;
    }

    fragColor = vec4(col, 1.0);
}