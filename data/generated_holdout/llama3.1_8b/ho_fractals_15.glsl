void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec2 c = vec2(0.0);

    float t = iTime * 0.1;

    for (int i = 0; i < 8; i++)
    {
        c = (c + 1.0) / 2.0;
        c = abs(c - 1.0);
        c = fract(c * 2.0 + t);
    }

    vec3 col = vec3(0.0);

    for (int i = 0; i < 8; i++)
    {
        col += pow(abs(c - 1.0), vec3(1.0, 1.0, 1.0));
        c = (c + 1.0) / 2.0;
        c = abs(c - 1.0);
        c = fract(c * 2.0 + t);
    }

    col = pow(col, vec3(1.0 / 2.0));

    fragColor = vec4(col, 1.0);
}