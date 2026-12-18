void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0 + sin(time) * 2.0;

    vec3 color = vec3(0.0);

    // Glow effect
    for (float i = 0.0; i < 10.0; i++) {
        float angle = i * 0.36;
        vec2 offset = vec2(cos(angle), sin(angle)) * scale;
        vec2 pos = uv + offset;
        float dist = length(pos);
        float glow = exp(-dist * dist * 0.05);
        color += vec3(1.0, 0.5, 0.0) * glow;
    }

    // Smoke effect
    for (float i = 0.0; i < 10.0; i++) {
        float angle = i * 0.36;
        vec2 offset = vec2(cos(angle), sin(angle)) * scale * 0.5;
        vec2 pos = uv + offset;
        float dist = length(pos);
        float smoke = exp(-dist * dist * 0.03);
        color += vec3(0.5, 0.5, 0.5) * smoke * 0.2;
    }

    // Fade out edges
    float edge = smoothstep(0.9, 1.0, length(uv));
    color *= 1.0 - edge;

    fragColor = vec4(color, 1.0);
}