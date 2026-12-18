// Shadertoy Raymarched Metaball Merging Shader

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 10.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float d = 1000.0;
    for (int i = 0; i < 64; i++)
    {
        vec3 p = ro + rd * t;
        float d1 = length(p) - 1.0;
        float d2 = length(p - vec3(2.0, 0.0, 0.0)) - 1.0;
        float d3 = length(p - vec3(-2.0, 0.0, 0.0)) - 1.0;
        d = min(d, min(d1, min(d2, d3)));
        t += d * 0.5;
    }

    vec3 col = vec3(0.0);
    if (d < 0.01)
    {
        col = vec3(1.0, 0.0, 0.0);
    }

    fragColor = vec4(col, 1.0);
}