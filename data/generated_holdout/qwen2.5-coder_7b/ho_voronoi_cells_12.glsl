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
    float d = length(max(s - 0.5, 0.0)) * scale;

    vec2 offset = vec2(0.0);
    for (int i = -1; i <= 1; i++) {
        for (int j = -1; j <= 1; j++) {
            vec2 o = vec2(float(i), float(j));
            vec2 n = q + o;
            vec2 d2 = n - uv;
            float d3 = length(d2);
            if (d3 < d) {
                d = d3;
                offset = o;
            }
        }
    }

    float noise = fract(sin(dot(q + offset, vec2(12.9898, 78.233))) * 43758.5453);
    noise = smoothstep(0.0, 0.1, noise);

    vec3 color = vec3(noise);
    color = mix(vec3(0.0), vec3(1.0), color);

    fragColor = vec4(color, 1.0);
}