// Raymarched Torus Shader
// By Qwen

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float time = iTime * 0.5;
    vec3 lightPos = vec3(sin(time) * 5.0, cos(time) * 5.0, 10.0);

    vec3 col = vec3(0.0);
    float t = 0.0;
    float dist = 0.0;

    for (int i = 0; i < 64; i++)
    {
        vec3 p = ro + rd * t;
        float d = length(p) - 1.0; // Torus radius
        dist += d * 0.1;
        t += d * 0.1;
        if (d < 0.01) break;
    }

    if (dist < 0.01)
    {
        vec3 n = normalize(vec3(dist - length(vec3(ro + rd * (dist - 0.01)) - vec3(0.0, 0.0, 1.0)), dist - length(vec3(ro + rd * (dist - 0.01)) - vec3(0.0, 0.0, -1.0)), dist - length(vec3(ro + rd * (dist - 0.01)) - vec3(1.0, 0.0, 0.0))));
        vec3 lightDir = normalize(lightPos - (ro + rd * dist));
        float diffuse = max(dot(n, lightDir), 0.0);
        col = vec3(1.0, 0.5, 0.0) * diffuse;
    }

    fragColor = vec4(col, 1.0);
}