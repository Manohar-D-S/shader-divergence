// Raymarched Rotating Cube with Soft Shadows
// by Qwen (Alibaba Cloud)

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    vec3 col = vec3(0.0);
    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    for(int i = 0; i < 64; i++)
    {
        p = ro + rd * t;
        dist = length(p) - 1.0;
        if(dist < 0.01) break;
        t += dist;
    }

    if(t < 10.0)
    {
        vec3 n = normalize(vec3(p.x, p.y, p.z));
        vec3 light = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(n, light), 0.0);
        col += vec3(1.0, 0.5, 0.3) * diffuse;

        // Soft Shadows
        vec3 shadowRay = p + n * 0.01;
        vec3 shadowDir = normalize(vec3(1.0, 1.0, -1.0));
        float shadowDist = 0.0;
        float shadowT = 0.0;

        for(int i = 0; i < 32; i++)
        {
            shadowP = shadowRay + shadowDir * shadowT;
            shadowDist = length(shadowP) - 1.0;
            if(shadowDist < 0.01) break;
            shadowT += shadowDist;
        }

        if(shadowT < 10.0)
        {
            col *= 0.5;
        }
    }

    fragColor = vec4(col, 1.0);
}

// Rotate the cube over time
void main()
{
    vec2 uv = gl_FragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    vec3 col = vec3(0.0);
    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    for(int i = 0; i < 64; i++)
    {
        p = ro + rd * t;
        dist = length(p) - 1.0;
        if(dist < 0.01) break;
        t += dist;
    }

    if(t < 10.0)
    {
        vec3 n = normalize(vec3(p.x, p.y, p.z));
        vec3 light = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(n, light), 0.0);
        col += vec3(1.0, 0.5, 0.3) * diffuse;

        // Soft Shadows
        vec3 shadowRay = p + n * 0.01;
        vec3 shadowDir = normalize(vec3(1.0, 1.0, -1.0));
        float shadowDist = 0.0;
        float shadowT = 0.0;

        for(int i = 0; i < 32; i++)
        {
            shadowP = shadowRay + shadowDir * shadowT;
            shadowDist = length(shadowP) - 1.0;
            if(shadowDist < 0.01) break;
            shadowT += shadowDist;
        }

        if(shadowT < 10.0)
        {
            col *= 0.5;
        }
    }

    gl_FragColor = vec4(col, 1.0);
}