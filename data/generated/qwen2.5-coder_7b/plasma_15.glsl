void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec3 color = vec3(0.0);

    for (int i = 0; i < 3; i++)
    {
        float angle = float(i) * 2.0943951023932; // 2 * pi / 3
        vec2 offset = vec2(cos(angle), sin(angle)) * scale;
        vec2 pos = uv + offset;
        pos.x += sin(pos.y * 10.0 + time) * 0.1;
        pos.y += cos(pos.x * 10.0 + time) * 0.1;
        pos *= 1.0 + sin(pos.x * pos.y * 10.0 + time) * 0.1;

        float dist = length(pos);
        float brightness = 1.0 / (dist * dist + 0.1);
        color += vec3(0.0, 1.0, 0.0) * brightness * 0.5;
    }

    color = clamp(color, 0.0, 1.0);
    fragColor = vec4(color, 1.0);
}