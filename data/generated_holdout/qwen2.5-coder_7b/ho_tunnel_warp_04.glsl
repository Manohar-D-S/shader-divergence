void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    float len = length(uv);
    float angle = atan(uv.y, uv.x);
    float c = cos(angle + t), s = sin(angle + t);

    uv.x = c * len;
    uv.y = s * len;

    float d = length(uv) * 0.5;
    float glow = smoothstep(0.0, 0.05, d) * smoothstep(0.1, 0.15, d);
    vec3 color = vec3(0, 0, 1) * glow;

    fragColor = vec4(color, 1.0);
}