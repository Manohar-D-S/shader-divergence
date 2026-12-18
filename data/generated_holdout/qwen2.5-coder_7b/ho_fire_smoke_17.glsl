void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float speed = 0.5;

    vec3 color = vec3(0.0);
    vec2 p = uv * scale;

    for (int i = 0; i < 10; i++)
    {
        float t = time + float(i) * 0.1;
        vec2 offset = vec2(sin(t), cos(t)) * speed * t;
        vec2 pos = p + offset;
        float dist = length(pos);
        float alpha = smoothstep(0.0, 1.0, dist / 20.0);
        color += vec3(1.0, 0.8, 0.6) * alpha;
    }

    color = clamp(color, 0.0, 1.0);
    fragColor = vec4(color, 1.0);
}