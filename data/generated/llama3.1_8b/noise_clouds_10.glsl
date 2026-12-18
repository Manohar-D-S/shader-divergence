uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float time = iTime * 0.1;

    float noise = snoise(vec3(uv.x * 10.0, uv.y * 10.0, time));
    noise = (noise + 1.0) * 0.5;

    vec3 col = vec3(0.5, 0.5, 0.5);

    col += vec3(
        sin((uv.x + time) * 3.14),
        sin((uv.y + time) * 3.14),
        sin((uv.x + uv.y + time) * 3.14)
    ) * 0.5;

    col += vec3(
        sin((uv.x + time) * 3.14 * 2.0),
        sin((uv.y + time) * 3.14 * 2.0),
        sin((uv.x + uv.y + time) * 3.14 * 2.0)
    ) * 0.2;

    col += vec3(
        sin((uv.x + time) * 3.14 * 3.0),
        sin((uv.y + time) * 3.14 * 3.0),
        sin((uv.x + uv.y + time) * 3.14 * 3.0)
    ) * 0.1;

    col = mix(col, vec3(1.0), noise);

    fragColor = vec4(col, 1.0);
}