void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    vec2 c = vec2(0.0, 0.0);
    vec2 z = vec2(0.0, 0.0);
    float maxIter = 256.0;
    float escapeRadius = 2.0;

    for (int i = 0; i < maxIter; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y);
        c = vec2(c.x * c.x - c.y * c.y, 2.0 * c.x * c.y);
        z = z + c;
        c = c + vec2(0.0, sin(iTime));
        if (dot(z, z) > escapeRadius * escapeRadius)
        {
            break;
        }
    }

    float col = 0.0;
    if (iTime < 1.0)
    {
        col = float(iIter) / maxIter;
    }
    else
    {
        col = 1.0 - float(iIter) / maxIter;
    }

    vec3 col3 = vec3(col, col, col);
    fragColor = vec4(col3, 1.0);
}