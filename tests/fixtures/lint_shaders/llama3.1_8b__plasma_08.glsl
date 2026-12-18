uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 10.0;
    float a = sin(t + uv.x * 10.0);
    float b = sin(t + uv.y * 10.0);
    float c = sin(t + uv.x * 20.0 + uv.y * 10.0);

    vec3 col = vec3(
        0.5 + 0.5 * (a + b + c),
        0.5 + 0.5 * (a - b + c),
        0.5 + 0.5 * (a + b - c)
    );

    fragColor = vec4(col, 1.0);
}