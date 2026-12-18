void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;

    vec2 p = uv * scale;
    vec2 q = floor(p);
    vec2 r = p - q;
    vec2 s = abs(r - 0.5);
    float d = length(max(s - 0.5, 0.0)) - 0.25;

    float f = 0.0;
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            vec2 offset = vec2(float(i), float(j));
            vec2 dist = r - offset;
            float distLength = length(dist);
            float cellDist = distLength - 0.25;
            float cellDistSmooth = smoothstep(0.2, 0.3, cellDist);
            f += cellDistSmooth * exp(-distLength * distLength * 10.0);
        }
    }

    fragColor = vec4(vec3(f), 1.0);
}