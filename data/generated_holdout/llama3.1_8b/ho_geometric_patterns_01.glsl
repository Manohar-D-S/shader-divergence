void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime;
    float r = sin(t + uv.x * 10.0) * 0.5 + 0.5;
    float g = sin(t + uv.y * 10.0) * 0.5 + 0.5;
    float b = sin(t + (uv.x + uv.y) * 10.0) * 0.5 + 0.5;

    vec3 col = vec3(r, g, b);

    fragColor = vec4(col, 1.0);
}