void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float time = iTime * 0.1;
    float freq = 10.0;
    float amp = 0.1;

    for (int i = 0; i < 64; i++) {
        float t = time + float(i) * 0.01;
        float x = uv.x + sin(t) * freq;
        float y = uv.y + cos(t) * freq;
        float d = length(vec2(x, y));
        col += vec3(sin(d * amp), cos(d * amp), 0.0);
    }

    col = pow(col, vec3(1.0/2.2));
    col = clamp(col, 0.0, 1.0);

    fragColor = vec4(col, 1.0);
}