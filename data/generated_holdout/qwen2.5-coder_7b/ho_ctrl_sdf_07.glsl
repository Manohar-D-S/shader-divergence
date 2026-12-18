// Shadertoy Raymarched Metaballs
// by Qwen

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 10.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float d = 100.0;
    for (int i = 0; i < 32; i++)
    {
        vec3 p = ro + rd * t;
        float d0 = length(p) - 1.0;
        float d1 = length(p - vec3(2.0, 0.0, 0.0)) - 1.0;
        float d2 = length(p + vec3(-2.0, 0.0, 0.0)) - 1.0;
        d = min(d, min(d0, min(d1, d2)));
        if (d < 0.01)
            break;
        t += d;
    }

    vec3 col = vec3(0.0);
    if (d < 0.01)
    {
        col = vec3(1.0, 0.5, 0.0);
    }

    fragColor = vec4(col, 1.0);
}