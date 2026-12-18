void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float t = iTime * 0.1;
    float r = length(uv);
    float a = atan(uv.y, uv.x);

    col += sin(r * 10.0 + t) * 0.5;
    col += sin(a * 20.0 + t) * 0.2;
    col += sin(r * 5.0 + t) * 0.1;

    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}