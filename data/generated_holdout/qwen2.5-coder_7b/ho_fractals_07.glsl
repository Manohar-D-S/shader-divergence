void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float angle = time * 0.1;
    float scale = 0.8;

    vec2 p = uv;
    for (int i = 0; i < 10; i++)
    {
        vec2 q = p;
        p = scale * (abs(q) / length(q)) * vec2(cos(angle), sin(angle));
        p = abs(p);
        p = min(p, 1.0);
        p = 1.0 - p;
        p = p * p * p;
        p = p * 2.0 - 1.0;
    }

    float brightness = length(p);
    brightness = pow(brightness, 2.0);

    fragColor = vec4(vec3(brightness), 1.0);
}