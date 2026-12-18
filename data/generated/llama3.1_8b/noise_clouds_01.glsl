void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float t = iTime*0.1;
    float t2 = t*0.1;

    for (int i=0; i<8; i++)
    {
        float f = 0.0;
        vec2 p = vec2(0.0);
        for (int j=0; j<8; j++)
        {
            p += vec2(sin(t2 + j*0.1), cos(t2 + j*0.1));
            f += sin(dot(p, uv) + t + j*0.1);
        }
        col += vec3(f);
    }

    col = pow(col, vec3(0.5));
    col = col*0.5+0.5;

    fragColor = vec4(col, 1.0);
}