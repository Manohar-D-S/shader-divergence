void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 0.05;
    float intensity = 0.0;

    for (int i = 0; i < 10; i++)
    {
        float angle = float(i) * 6.28318530718 / 10.0;
        vec2 offset = vec2(cos(angle), sin(angle)) * scale;
        intensity += sin(uv.x * 10.0 + uv.y * 10.0 + time + offset.x) * 0.1;
    }

    intensity = abs(intensity);
    intensity = smoothstep(0.0, 1.0, intensity);

    vec3 color = vec3(1.0, 0.5, 0.0) * intensity;
    color = mix(color, vec3(0.0), smoothstep(0.9, 1.0, intensity));

    fragColor = vec4(color, 1.0);
}