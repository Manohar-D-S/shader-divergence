void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col = vec3(0.0);

    float t = iTime * 0.1;
    float freq = 10.0;
    float amp = 0.5;
    float off = 0.0;

    for (int i = 0; i < 10; i++) {
        float f = freq * float(i) + t;
        float a = amp * sin(f);
        float o = off + sin(f * 0.5) * 0.1;
        col += vec3(sin(f + o) * a);
    }

    col = pow(col, vec3(2.0));
    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}