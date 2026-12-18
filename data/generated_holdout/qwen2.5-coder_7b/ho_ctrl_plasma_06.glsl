void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float angle = atan(uv.y, uv.x);
    float radius = length(uv);
    float spiral = angle * radius * 10.0 + time;

    vec3 color = vec3(0.0);
    for (int i = 0; i < 3; i++)
    {
        float offset = float(i) * 123.456;
        float noise = fract(sin(spiral + offset) * 12345.678);
        color += vec3(noise) * 0.3;
    }

    color = clamp(color, 0.0, 1.0);
    fragColor = vec4(color, 1.0);
}