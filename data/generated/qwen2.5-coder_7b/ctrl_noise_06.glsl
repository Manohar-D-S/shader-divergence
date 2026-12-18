void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    // Cloud parameters
    float cloudScale = 10.0;
    float cloudSpeed = 0.5;
    float cloudDetail = 10.0;

    // Perlin noise function
    float perlin(vec2 p)
    {
        vec2 i = floor(p);
        vec2 f = fract(p);
        f = f * f * (3.0 - 2.0 * f);
        vec2 u = f * f;
        vec2 v = u * f;
        vec2 w = v * f;

        vec2 h00 = vec2(0.0, 1.0);
        vec2 h10 = vec2(1.0, 1.0);
        vec2 h01 = vec2(0.0, 0.0);
        vec2 h11 = vec2(1.0, 0.0);

        float n00 = dot(h00, vec2(i.x, i.y));
        float n10 = dot(h10, vec2(i.x + 1.0, i.y));
        float n01 = dot(h01, vec2(i.x, i.y + 1.0));
        float n11 = dot(h11, vec2(i.x + 1.0, i.y + 1.0));

        float n0 = mix(n00, n10, f.x);
        float n1 = mix(n01, n11, f.x);
        float n = mix(n0, n1, f.y);

        return n * 2.0 - 1.0;
    }

    // Cloud function
    float cloud(vec2 p)
    {
        float c = 0.0;
        float scale = cloudScale;

        for (int i = 0; i < 4; i++)
        {
            c += perlin(p * scale) * scale;
            scale *= 0.5;
        }

        return c;
    }

    // Main cloud effect
    float cloudEffect = cloud(uv * cloudDetail + time * cloudSpeed);
    cloudEffect = smoothstep(0.0, 1.0, cloudEffect);

    // Color
    vec3 color = vec3(cloudEffect, cloudEffect * 0.5, cloudEffect * 0.3);
    color = pow(color, vec3(1.0 / 2.2));

    fragColor = vec4(color, 1.0);
}