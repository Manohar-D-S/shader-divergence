void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float t = iTime * 0.1;

    float a = sin(uv.x * 10.0 + t);
    float b = sin(uv.y * 10.0 + t + 3.14);
    float c = sin(uv.x * 20.0 + t + 2.71);
    float d = sin(uv.y * 20.0 + t + 4.71);

    float r = a * b;
    float g = c * d;
    float b = a * c;

    r = mix(r, 0.0, step(0.0, g));
    g = mix(g, 0.0, step(0.0, r));
    b = mix(b, 0.0, step(0.0, r));

    r = mix(r, 1.0, step(1.0, g));
    g = mix(g, 1.0, step(1.0, r));
    b = mix(b, 1.0, step(1.0, r));

    r = mix(r, 0.0, step(0.0, b));
    g = mix(g, 0.0, step(0.0, b));
    b = mix(b, 0.0, step(0.0, g));

    r = mix(r, 1.0, step(1.0, b));
    g = mix(g, 1.0, step(1.0, b));
    b = mix(b, 1.0, step(1.0, g));

    r = mix(r, 0.0, step(0.0, b));
    g = mix(g, 0.0, step(0.0, b));
    b = mix(b, 0.0, step(0.0, g));

    r = mix(r, 1.0, step(1.0, b));
    g = mix(g, 1.0, step(1.0, b));
    b = mix(b, 1.0, step(1.0, g));

    fragColor = vec4(r, g, b, 1.0);
}