void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float noise = 0.0;

    for (int i = 0; i < 4; i++) {
        vec2 p = uv * scale + vec2(float(i) * 0.25, time);
        noise += abs(sin(p.x * 123.45 + p.y * 678.90)) * 0.5;
        scale *= 2.0;
    }

    noise = fract(noise * 10.0);
    noise = smoothstep(0.4, 0.6, noise);

    vec3 color = vec3(noise);
    color = mix(vec3(1.0, 0.5, 0.0), vec3(0.0, 0.0, 1.0), noise);

    float glow = smoothstep(0.45, 0.55, noise);
    color += vec3(glow) * 0.5;

    fragColor = vec4(color, 1.0);
}