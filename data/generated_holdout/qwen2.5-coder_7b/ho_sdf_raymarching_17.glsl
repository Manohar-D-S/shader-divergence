void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0, 0, 5);
    vec3 rd = normalize(vec3(uv, -1));

    vec3 col = vec3(0);
    float t = 0.0;
    float d = 0.0;

    for(int i = 0; i < 64; i++)
    {
        vec3 p = ro + rd * t;
        d = length(p) - 1.0;
        if(d < 0.01) break;
        t += d * 0.5;
    }

    if(d < 0.01)
    {
        vec3 n = normalize(vec3(t, t, t));
        vec3 light = normalize(vec3(1, 1, -1));
        float diffuse = max(dot(n, light), 0.0);
        vec3 shadow = vec3(0);
        vec3 p = ro + rd * t;
        float d2 = length(p - vec3(0, 0, 0));
        if(d2 < 1.0)
        {
            vec3 light2 = normalize(vec3(1, -1, 1));
            float diffuse2 = max(dot(n, light2), 0.0);
            shadow = vec3(0.5) * diffuse2;
        }
        col = vec3(1, 0, 0) * diffuse + shadow;
    }

    fragColor = vec4(col, 1.0);
}