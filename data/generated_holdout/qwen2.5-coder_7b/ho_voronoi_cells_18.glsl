void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    vec2 p = uv * 10.0 + time;
    vec2 q = vec2(floor(p.x), floor(p.y));
    vec2 r = p - q;
    vec2 s = vec2(0.5, 0.5) - abs(r - 0.5);
    float d = length(max(s, 0.0)) + min(max(s.x, s.y), 0.0);
    d = 1.0 - smoothstep(0.0, 0.05, d);

    vec3 col = vec3(d);
    col = mix(col, vec3(1.0, 0.5, 0.0), sin(uv.x * 10.0 + time) * 0.5 + 0.5);
    col = mix(col, vec3(0.0, 1.0, 0.5), cos(uv.y * 10.0 + time) * 0.5 + 0.5);

    fragColor = vec4(col, 1.0);
}