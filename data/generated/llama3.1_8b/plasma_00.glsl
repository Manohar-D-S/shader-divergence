void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime * 0.1;
    float z = sin((uv.x + t) * 10.0);
    float y = sin((uv.y + t) * 10.0);

    vec3 col = vec3(z, y, 0.0);
    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}