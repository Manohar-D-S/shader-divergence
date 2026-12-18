void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 10.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float d = 1000.0;
    for(int i = 0; i < 64; i++)
    {
        vec3 p = ro + rd * t;
        float d0 = length(p) - 1.0;
        float d1 = length(p - vec3(2.0, 0.0, 0.0)) - 1.0;
        float d2 = length(p + vec3(-2.0, 0.0, 0.0)) - 1.0;
        float d3 = length(p - vec3(0.0, 2.0, 0.0)) - 1.0;
        float d4 = length(p + vec3(0.0, -2.0, 0.0)) - 1.0;
        d = min(d, min(min(d0, d1), min(d2, min(d3, d4))));
        if(d < 0.01) break;
        t += d;
    }

    vec3 col = vec3(0.0);
    if(d < 0.01)
    {
        vec3 p = ro + rd * t;
        float d0 = length(p) - 1.0;
        float d1 = length(p - vec3(2.0, 0.0, 0.0)) - 1.0;
        float d2 = length(p + vec3(-2.0, 0.0, 0.0)) - 1.0;
        float d3 = length(p - vec3(0.0, 2.0, 0.0)) - 1.0;
        float d4 = length(p + vec3(0.0, -2.0, 0.0)) - 1.0;

        float f0 = smoothstep(0.0, 0.01, d0);
        float f1 = smoothstep(0.0, 0.01, d1);
        float f2 = smoothstep(0.0, 0.01, d2);
        float f3 = smoothstep(0.0, 0.01, d3);
        float f4 = smoothstep(0.0, 0.01, d4);

        col = vec3(f0 + f1 + f2 + f3 + f4) * 0.5;
        col = pow(col, vec3(1.0 / 2.2));
    }

    fragColor = vec4(col, 1.0);
}