// GLSL code for a crystal-like Voronoi mosaic shader

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    vec2 p = uv * 10.0 + time;

    vec2 q = floor(p);
    vec2 r = p - q;
    vec2 s = r - abs(r);
    float d = length(s);

    vec2 n = floor(q + 0.5);
    vec2 o = n + vec2(1.0, 0.0);
    vec2 p = n + vec2(0.0, 1.0);
    vec2 q = n + vec2(1.0, 1.0);

    float d1 = length(r - (q - abs(q - 0.5)));
    float d2 = length(r - (p - abs(p - 0.5)));
    float d3 = length(r - (o - abs(o - 0.5)));
    float d4 = length(r - (n - abs(n - 0.5)));

    float minDist = min(min(d, d1), min(d2, d3));
    minDist = min(minDist, d4);

    float color = smoothstep(0.0, 0.01, minDist);

    vec3 col = vec3(color);
    col = col * col * col;

    fragColor = vec4(col, 1.0);
}