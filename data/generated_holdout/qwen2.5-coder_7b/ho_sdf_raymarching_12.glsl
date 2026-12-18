void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float time = iTime * 0.5;
    float sphereRadius = 1.0;
    vec3 sphereCenter = vec3(0.0, 0.0, -2.0);

    float floorHeight = -1.0;

    vec3 color = vec3(0.0);

    for (int i = 0; i < 64; i++)
    {
        vec3 p = ro + rd * i * 0.05;
        float d = length(p - sphereCenter) - sphereRadius;
        if (d < 0.01) 
        {
            color = vec3(1.0, 0.0, 0.0);
            break;
        }
        d = max(d, -floorHeight - p.y);
        if (d < 0.01) 
        {
            color = vec3(0.0, 1.0, 0.0);
            break;
        }
    }

    fragColor = vec4(color, 1.0);
}