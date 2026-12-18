void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.x -= 0.5;
    uv.y -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 0.05;
    float smoke = 0.0;

    for (int i = 0; i < 10; i++)
    {
        float t = time + float(i) * 0.1;
        float x = uv.x + sin(t) * scale;
        float y = uv.y + cos(t) * scale;
        float d = length(vec2(x, y));
        smoke += exp(-d * d * 10.0);
    }

    smoke = pow(smoke, 2.0);
    smoke = clamp(smoke, 0.0, 1.0);

    fragColor = vec4(vec3(smoke), 1.0);
}