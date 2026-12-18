void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float noise = 0.0;

    for (int i = 0; i < 8; i++)
    {
        float angle = float(i) * 0.25 * PI;
        vec2 offset = vec2(cos(angle), sin(angle)) * time;
        noise += fract(sin(uv.x * scale + offset.x) * sin(uv.y * scale + offset.y) * 10000.0);
    }

    noise = (noise - 0.5) * 2.0;
    noise = smoothstep(-0.2, 0.2, noise);

    fragColor = vec4(noise, noise, noise, 1.0);
}