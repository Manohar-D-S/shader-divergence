void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;

    vec2 p = uv;
    vec2 q = uv;
    vec2 r = uv;

    float d1 = length(p - vec2(sin(time), cos(time)));
    float d2 = length(q - vec2(cos(time), sin(time)));
    float d3 = length(r - vec2(sin(time + 2.0), cos(time + 2.0)));

    float minDist = min(min(d1, d2), d3);

    float color = 1.0 - smoothstep(0.0, 0.01, minDist);

    fragColor = vec4(vec3(color), 1.0);
}