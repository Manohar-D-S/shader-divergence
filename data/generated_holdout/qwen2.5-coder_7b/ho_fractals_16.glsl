void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float zoom = 1.0 + sin(iTime * 0.5) * 0.5;
    uv /= zoom;

    vec2 c = uv * 2.0 - 1.0;
    c.x *= iResolution.x / iResolution.y;

    vec2 z = vec2(0.0);
    int maxIter = 100;
    float iter = 0.0;

    for (int i = 0; i < maxIter; i++)
    {
        z = vec2(z.x * z.x - z.y * z.y, 2.0 * z.x * z.y) + c;
        if (length(z) > 2.0)
        {
            iter = float(i);
            break;
        }
    }

    float brightness = 1.0 - iter / float(maxIter);
    brightness = pow(brightness, 2.0);

    fragColor = vec4(vec3(brightness), 1.0);
}