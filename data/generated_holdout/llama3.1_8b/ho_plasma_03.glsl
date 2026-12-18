void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float t = iTime * 0.1;

    for (int i = 0; i < 10; i++) {
        float a = sin(t + i * 0.1);
        float b = cos(t + i * 0.1);
        float c = sin(t + i * 0.2);
        float d = cos(t + i * 0.2);

        vec2 p = vec2(
            uv.x * a + b,
            uv.y * c + d
        );

        float r = length(p);
        float g = r * sin(r * 0.1);
        float b = r * cos(r * 0.1);

        col += vec3(r, g, b);
    }

    col = pow(col, vec3(0.5));
    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}