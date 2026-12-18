void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float shift = sin(time) * 0.5 + 0.5;

    uv.x += shift * 0.1;
    uv.y += shift * 0.1;

    float r = sin(uv.x * scale + time) * 0.5 + 0.5;
    float g = sin(uv.y * scale + time + 2.0) * 0.5 + 0.5;
    float b = sin(uv.x * scale + uv.y * scale + time + 4.0) * 0.5 + 0.5;

    float a = 1.0 - length(uv) * 0.5;

    fragColor = vec4(r, g, b, a);
}