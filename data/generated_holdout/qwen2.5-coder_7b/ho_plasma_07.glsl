void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float intensity = 0.5;

    vec3 color = vec3(0.0);

    for (int i = 0; i < 3; i++)
    {
        float angle = float(i) * 2.0 * PI / 3.0;
        vec2 offset = vec2(cos(angle), sin(angle)) * scale;
        vec2 pos = uv + offset;
        pos.x += sin(pos.y * 10.0 + time) * 0.1;
        pos.y += cos(pos.x * 10.0 + time) * 0.1;
        float dist = length(pos);
        color += vec3(1.0 - smoothstep(0.0, 0.1, dist)) * intensity;
    }

    color = clamp(color, 0.0, 1.0);
    color = mix(color, vec3(0.0), 0.5);
    color = mix(color, vec3(1.0), 0.5);

    fragColor = vec4(color, 1.0);
}