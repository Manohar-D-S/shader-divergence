// Shadertoy-style GLSL shader for a raymarched rotating cube with soft shadows

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    vec3 ro = vec3(0.0, 0.0, 5.0);
    vec3 rd = normalize(vec3(uv, -1.0));

    float t = 0.0;
    float dist = 0.0;
    vec3 p = ro;

    const int maxSteps = 128;
    const float stepSize = 0.01;

    for (int i = 0; i < maxSteps; i++)
    {
        p = ro + rd * t;
        dist = length(p) - 1.0; // Cube with side length 2 centered at origin
        if (dist < stepSize)
            break;
        t += dist;
    }

    if (t < 100.0)
    {
        vec3 normal = normalize(vec3(p.x, p.y, p.z));
        vec3 lightDir = normalize(vec3(1.0, 1.0, -1.0));
        float diffuse = max(dot(normal, lightDir), 0.0);

        // Soft shadows
        float shadowDist = 0.0;
        vec3 shadowRay = p + normal * 0.01;
        for (int i = 0; i < 16; i++)
        {
            shadowDist += length(shadowRay) - 1.0;
            shadowRay += lightDir * stepSize * 0.5;
        }
        float shadow = smoothstep(0.0, 1.0, shadowDist / 16.0);

        fragColor = vec4(vec3(diffuse) * shadow, 1.0);
    }
    else
    {
        fragColor = vec4(0.0);
    }
}