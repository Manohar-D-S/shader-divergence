void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float t = iTime * 0.1;
    float a = sin(t + uv.x * 10.0);
    float b = sin(t + uv.y * 10.0);
    float c = sin(t + uv.x * 20.0);
    float d = sin(t + uv.y * 20.0);

    col += vec3(a, b, c);
    col += vec3(b, a, d);
    col += vec3(c, d, a);
    col += vec3(d, c, b);

    col = col * 0.1 + 0.9;

    col = pow(col, vec3(0.5));

    vec3 bloomCol = vec3(0.0);
    float bloom = 0.0;
    for (int i = 0; i < 10; i++) {
        bloomCol += col * pow(0.5, float(i));
        bloom += pow(0.5, float(i));
    }
    bloomCol /= bloom;

    col = mix(col, bloomCol, 0.5);

    fragColor = vec4(col, 1.0);
}