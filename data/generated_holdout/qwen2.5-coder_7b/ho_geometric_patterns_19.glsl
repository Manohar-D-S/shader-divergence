void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    float scale = 0.5;
    float angle = 0.0;

    vec3 color = vec3(0.0);

    for (int i = 0; i < 12; i++) {
        angle += 2.0 * PI / 12.0;
        float dist = length(uv - vec2(cos(angle + t), sin(angle + t))) * scale;
        float opacity = smoothstep(0.0, 0.01, dist);
        color += vec3(opacity) * vec3(1.0, 0.5, 0.0);
    }

    fragColor = vec4(color, 1.0);
}