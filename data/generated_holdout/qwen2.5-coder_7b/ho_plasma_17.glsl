void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    float scale = 10.0;

    vec3 color = vec3(0.0);

    for (int i = 0; i < 3; i++)
    {
        float angle = float(i) * 2.0 * PI / 3.0;
        vec2 offset = vec2(cos(angle), sin(angle)) * scale;
        vec2 pos = uv + offset;

        pos.x += sin(pos.y * 10.0 + t) * 0.1;
        pos.y += cos(pos.x * 10.0 + t) * 0.1;

        float dist = length(pos);
        float intensity = smoothstep(0.0, 0.05, dist);
        vec3 plasma = vec3(sin(pos.x * 10.0 + t), cos(pos.y * 10.0 + t), sin(pos.x * pos.y * 10.0 + t));

        color += plasma * intensity * 0.5;
    }

    color = pow(color, vec3(1.0 / 2.2));
    fragColor = vec4(color, 1.0);
}