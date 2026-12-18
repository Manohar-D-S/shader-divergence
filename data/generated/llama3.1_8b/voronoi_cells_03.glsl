void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 iuv = floor(uv);
    vec2 fuv = fract(uv);

    float noise = 0.0;

    for (int x = -1; x <= 1; x++)
    {
        for (int y = -1; y <= 1; y++)
        {
            vec2 p = iuv + vec2(x, y);
            vec2 f = p + vec2(fuv);
            float d = length(f);
            noise += 1.0 - smoothstep(0.0, 0.5, d);
        }
    }

    noise = 1.0 - smoothstep(0.0, 0.5, noise);

    vec3 col = vec3(noise);
    col = mix(col, vec3(1.0), sin(iTime));

    fragColor = vec4(col, 1.0);
}