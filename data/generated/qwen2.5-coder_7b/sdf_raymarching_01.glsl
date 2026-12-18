void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Input: iTime, iResolution
    // Output: fragColor

    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    vec3 lightPos = vec3(2.0, 2.0, 2.0);
    vec3 lightDir = normalize(lightPos - ro);

    float shadow = 1.0;

    for (int i = 0; i < 64; i++)
    {
        p = ro + rd * t;
        dist = length(p) - 1.0;
        if (dist < 0.01) break;
        t += dist;
    }

    if (dist < 0.01)
    {
        vec3 normal = normalize(vec3(p.x, p.y, p.z));
        vec3 lightDir = normalize(lightPos - p);
        float diffuse = max(dot(normal, lightDir), 0.0);

        float shadowDist = 0.0;
        float shadowT = 0.0;
        for (int i = 0; i < 64; i++)
        {
            shadowT += 0.01;
            shadowDist = length(ro + lightDir * shadowT) - 1.0;
            if (shadowDist < 0.01) break;
        }

        if (shadowDist < 0.01)
        {
            shadow = 0.5;
        }

        vec3 color = vec3(1.0, 0.5, 0.0) * diffuse * shadow;
        fragColor = vec4(color, 1.0);
    }
    else
    {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
}