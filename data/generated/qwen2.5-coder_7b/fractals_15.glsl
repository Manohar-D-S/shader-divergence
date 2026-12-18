void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 1.0;
    vec2 p = uv;

    for (int i = 0; i < 10; i++)
    {
        float angle = i * 2.0 * 3.14159 / 5.0;
        float r = length(p);
        float theta = atan(p.y, p.x);
        p = scale * vec2(cos(theta + angle) * r, sin(theta + angle) * r);
        p.x *= 0.95;
        p.y *= 0.95;
    }

    float dist = length(p) * 0.5;
    dist = 1.0 - smoothstep(0.0, 0.1, dist);

    vec3 color = vec3(dist);
    color = pow(color, vec3(1.0 / 2.2));

    fragColor = vec4(color, 1.0);
}