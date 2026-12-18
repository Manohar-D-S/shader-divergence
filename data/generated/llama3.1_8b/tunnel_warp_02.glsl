void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime;
    float r = length(uv);
    float a = atan(uv.y, uv.x);

    float twist = sin(a + t * 0.1);
    float r2 = r * (1.0 + twist * 0.5);

    vec3 col = vec3(
        sin(r2 * 0.1 + t * 0.01),
        sin(r2 * 0.2 + t * 0.02),
        sin(r2 * 0.3 + t * 0.03)
    );

    col = col * 0.5 + 0.5;
    col = pow(col, vec3(2.0));

    fragColor = vec4(col, 1.0);
}