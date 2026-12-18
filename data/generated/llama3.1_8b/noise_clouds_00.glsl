void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float t = iTime * 0.1;
    float s = sin(t);
    float c = cos(t);

    vec2 p = vec2(0.0);
    for (int i = 0; i < 6; i++)
    {
        p = vec2(s * p.x - c * p.y, s * p.y + c * p.x);
        col += 0.1 * sin(10.0 * p.x + iTime) * sin(10.0 * p.y + iTime);
    }

    col = pow(col, 0.5);
    col = mix(vec3(0.0), col, step(0.5, col.r));
    col = mix(col, vec3(1.0), step(0.5, col.r));

    fragColor = vec4(col, 1.0);
}