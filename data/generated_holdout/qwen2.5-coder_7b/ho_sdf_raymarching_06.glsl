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
        if (d < 0.01) break;
        t += d;
    }

    if (d < 0.01)
    {
        vec3 lightPos = vec3(2.0, 2.0, -2.0);
        vec3 lightDir = normalize(lightPos - p);
        float diffuse = max(dot(n, lightDir), 0.0);
        col = vec3(1.0, 0.0, 0.0) * diffuse;
    }

    fragColor = vec4(col, 1.0);
}