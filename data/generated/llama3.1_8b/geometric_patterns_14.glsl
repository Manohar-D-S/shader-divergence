void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 iuv = floor(uv);
    vec2 fuv = fract(uv);

    float t = iTime * 0.1;

    vec3 col = vec3(0.0);

    for (int x = 0; x < 2; x++)
    for (int y = 0; y < 2; y++)
    {
        vec2 p = vec2(x, y);
        vec2 r = p * 2.0 + iuv;
        vec2 q = r * 2.0 + fuv;

        float d = length(q - vec2(0.5, 0.5));
        float s = sin(d * 10.0 + t);

        col += mix(vec3(1.0), vec3(0.0), step(0.5 - s, d));
    }

    fragColor = vec4(col, 1.0);
}