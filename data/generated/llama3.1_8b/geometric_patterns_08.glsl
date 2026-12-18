void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= floor(uv);
    uv *= 2.0;

    float angle = iTime * 0.1;
    vec2 center = vec2(0.5, 0.5);

    vec2 pos = uv - center;
    pos = vec2(sin(angle + pos.x * 3.14), cos(angle + pos.y * 3.14));
    pos += center;

    float radius = length(pos - center);
    float detail = sin(radius * 3.14) * 0.5 + 0.5;

    vec3 col = vec3(detail, detail, detail);

    fragColor = vec4(col, 1.0);
}