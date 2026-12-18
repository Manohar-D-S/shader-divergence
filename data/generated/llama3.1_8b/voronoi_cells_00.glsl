void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 p = floor(uv*10.0);
    vec2 f = fract(uv*10.0);

    float id = 0.0;
    float minDist = 1000.0;
    for (int i = -1; i <= 1; i++)
    {
        for (int j = -1; j <= 1; j++)
        {
            vec2 cur = p + vec2(i, j);
            float dist = length((cur + f) - iResolution.xy/10.0);
            if (dist < minDist)
            {
                minDist = dist;
                id = float(i + 10*j);
            }
        }
    }

    vec3 col = vec3(id, 0.0, 0.0);
    col = mix(col, vec3(1.0, 1.0, 1.0), smoothstep(0.0, 0.1, minDist));
    col = mix(col, vec3(0.0, 0.0, 0.0), smoothstep(0.1, 0.2, minDist));

    fragColor = vec4(col, 1.0);
}