void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float smoke = 0.0;

    for (int i = 0; i < 10; i++)
    {
        float t = time + float(i) * 0.1;
        float offset = sin(t) * 0.1;
        float dist = length(uv - vec2(0.0, offset));
        float f = smoothstep(0.0, 0.1, dist);
        smoke += f * exp(-dist * dist * scale);
    }

    smoke = smoothstep(0.0, 0.1, smoke);
    smoke = pow(smoke, 2.0);

    fragColor = vec4(vec3(smoke), 1.0);
}