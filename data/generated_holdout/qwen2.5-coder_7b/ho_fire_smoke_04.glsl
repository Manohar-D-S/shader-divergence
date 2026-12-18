void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.x -= 0.5;
    uv.y -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 0.5 + 0.5 * sin(time);
    float flicker = 0.5 + 0.5 * sin(time * 2.0);
    float intensity = scale * flicker;

    uv.x += sin(time) * 0.05;
    uv.y += cos(time) * 0.05;

    float dist = length(uv);
    float color = 1.0 - smoothstep(0.2, 0.3, dist);
    color *= intensity;

    vec3 flameColor = vec3(1.0, 0.5, 0.0);
    fragColor = vec4(flameColor * color, 1.0);
}