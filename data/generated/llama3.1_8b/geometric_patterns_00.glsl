void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= floor(uv);
    uv *= 2.0;
    uv += 0.5;

    vec2 p = vec2(sin(iTime), cos(iTime));
    p *= 2.0;
    p += uv;

    float a = atan(p.y, p.x);
    float r = length(p);
    float s = sin(a);
    float c = cos(a);

    vec2 q = vec2(c * r, s * r);

    vec3 col = vec3(0.0);

    if (q.x > 0.0 && q.x < 1.0 && q.y > 0.0 && q.y < 1.0)
    {
        col = vec3(1.0);
    }

    fragColor = vec4(col, 1.0);
}