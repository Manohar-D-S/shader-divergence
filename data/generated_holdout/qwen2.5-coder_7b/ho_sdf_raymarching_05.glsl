void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0, 0, 5);
    vec3 rd = normalize(vec3(uv, -1));

    vec3 col = vec3(0);
    float t = 0.0;
    for (int i = 0; i < 64; i++)
    {
        vec3 p = ro + rd * t;
        float d = length(p) - 1.0;
        if (d < 0.01) break;
        t += d * 0.5;
    }

    if (t < 100.0)
    {
        vec3 p = ro + rd * t;
        vec3 n = normalize(vec3(p, 1.0) - vec3(0, 0, 1.0));
        vec3 light = normalize(vec3(1, 1, -1));
        float diffuse = max(dot(n, light), 0.0);
        col = vec3(1) * diffuse;

        // Soft shadowing
        float shadow = 1.0;
        vec3 shadowRay = normalize(vec3(1, 1, -1));
        float shadowDist = length(vec3(0, 0, 1) - p);
        for (float dist = 0.1; dist < shadowDist; dist += 0.1)
        {
            if (length(vec3(0, 0, 1) - (p + shadowRay * dist)) < 1.0)
            {
                shadow -= 0.1;
                break;
            }
        }
        col *= shadow;
    }

    fragColor = vec4(col, 1.0);
}