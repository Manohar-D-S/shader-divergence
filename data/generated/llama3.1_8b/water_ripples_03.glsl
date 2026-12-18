void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = (fragCoord - 0.5 * iResolution.xy) / iResolution.y;
    float t = iTime;

    vec2 p = vec2(
        sin(uv.x * 10.0 + t * 0.1) * 0.5 + uv.x,
        sin(uv.y * 10.0 + t * 0.1) * 0.5 + uv.y
    );

    float d = length(p) * 10.0;

    vec3 col = vec3(
        sin(d * 0.1 + t * 0.1),
        sin(d * 0.1 + t * 0.1 + 3.14),
        sin(d * 0.1 + t * 0.1 + 6.28)
    );

    col = mix(vec3(0.0), col, smoothstep(0.0, 0.5, d));

    fragColor = vec4(col, 1.0);
}