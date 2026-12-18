// Shadertoy Raymarched Spinning Cube with Soft Shadowing

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float time = iTime * 0.5;
    mat4 rotation = mat4(
        cos(time), 0.0, sin(time), 0.0,
        0.0, 1.0, 0.0, 0.0,
        -sin(time), 0.0, cos(time), 0.0,
        0.0, 0.0, 0.0, 1.0
    );
    rd = (rotation * vec4(rd, 0.0)).xyz;

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    for (int i = 0; i < 128; i++)
    {
        p = ro + rd * t;
        dist = length(p) - 1.0;
        if (dist < 0.01) break;
        t += dist * 0.5;
    }

    vec3 col = vec3(0.0);
    if (dist < 0.01)
    {
        vec3 normal = normalize(p);
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);

        vec3 shadowRo = p + normal * 0.01;
        vec3 shadowRd = lightDir;
        float shadowDist = 0.0;
        float shadowT = 0.0;

        for (int i = 0; i < 64; i++)
        {
            shadowT += shadowDist * 0.5;
            shadowDist = length(shadowRo + shadowRd * shadowT) - 1.0;
            if (shadowDist < 0.01) break;
        }

        if (shadowDist > 0.01)
        {
            col = vec3(diffuse);
        }
    }

    fragColor = vec4(col, 1.0);
}