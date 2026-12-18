void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    uv.y += time * 0.2;

    vec3 col = vec3(0.0);

    float scale = 1.0;
    float total = 0.0;
    float weight = 1.0;

    for (int i = 0; i < 8; i++)
    {
        vec2 p = uv * scale;
        float n = fract(sin(mod(dot(p, vec2(12.9898, 78.233)), 6.28318530718)) * 43758.5453);
        col += n * weight;
        total += weight;
        scale *= 2.0;
        weight *= 0.5;
    }

    col /= total;
    col = pow(col, vec3(1.0 / 2.2));

    fragColor = vec4(col, 1.0);
}