void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    float scale = 1.0 + sin(t) * 0.5;
    uv *= scale;

    float angle = sin(t) * 0.5 + 0.5;
    uv = mat2(cos(angle), -sin(angle), sin(angle), cos(angle)) * uv;

    uv += 0.5;
    uv *= iResolution.xy;

    vec3 col = vec3(0.0);
    col += sin(uv.x * 10.0) * 0.5 + 0.5;
    col += cos(uv.y * 10.0) * 0.5 + 0.5;
    col += sin(uv.x * 10.0 + uv.y * 10.0) * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}