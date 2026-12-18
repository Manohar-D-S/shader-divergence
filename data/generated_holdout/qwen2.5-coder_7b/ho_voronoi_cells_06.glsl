void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec2 p = uv * scale;
    vec2 i = floor(p);
    vec2 f = fract(p);

    float m = 1e9;
    for (int j = -1; j <= 1; j++) {
        for (int k = -1; k <= 1; k++) {
            vec2 g = vec2(float(j), float(k));
            vec2 o = vec2(sqrt(g.x * g.x + g.y * g.y), 0.0);
            o = cos(o * time) * 0.5 + 0.5;
            o = o * 2.0 - 1.0;
            vec2 r = f - g - o;
            float d = length(r);
            m = min(m, d);
        }
    }

    vec3 col = vec3(m);
    col = pow(col, vec3(2.0));
    col = clamp(col, 0.0, 1.0);

    fragColor = vec4(col, 1.0);
}