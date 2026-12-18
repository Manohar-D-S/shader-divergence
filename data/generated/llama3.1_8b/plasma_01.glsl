void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    for (int i = 0; i < 10; i++)
    {
        float a = sin(iTime + i * 0.1);
        float b = sin(iTime + i * 0.2);
        float c = sin(iTime + i * 0.3);
        float d = sin(iTime + i * 0.4);

        float r = sin(a + b + c + d);
        float g = sin(a + b - c - d);
        float b = sin(a - b + c - d);

        col += vec3(r, g, b);
    }

    col = pow(col, vec3(0.5));
    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}