void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec2 p = vec2(0.0);

    float a = 0.0;
    float b = 0.0;
    float c = 0.0;
    float d = 0.0;

    float t = iTime * 0.1;

    for (int i = 0; i < 10; i++) {
        p = abs(p);
        p = abs(p - vec2(0.5));
        p = abs(p - vec2(0.5, 0.5));
        p = abs(p - vec2(0.5, -0.5));
        p = abs(p - vec2(-0.5, 0.5));
        p = abs(p - vec2(-0.5, -0.5));
        p = abs(p - vec2(0.5));
        p = abs(p - vec2(0.5, 0.5));
        p = abs(p - vec2(0.5, -0.5));
        p = abs(p - vec2(-0.5, 0.5));
        p = abs(p - vec2(-0.5, -0.5));

        a = sin(t + i * 0.1);
        b = sin(t + i * 0.2);
        c = sin(t + i * 0.3);
        d = sin(t + i * 0.4);

        p = p * mat2(
            cos(a), -sin(a),
            sin(a), cos(a)
        ) * mat2(
            cos(b), -sin(b),
            sin(b), cos(b)
        ) * mat2(
            cos(c), -sin(c),
            sin(c), cos(c)
        ) * mat2(
            cos(d), -sin(d),
            sin(d), cos(d)
        );
    }

    vec3 col = vec3(0.0);
    col += 0.1 * sin(p.x * 10.0 + iTime * 0.1);
    col += 0.1 * sin(p.y * 10.0 + iTime * 0.1);
    col += 0.1 * sin(p.x * 20.0 + iTime * 0.1);
    col += 0.1 * sin(p.y * 20.0 + iTime * 0.1);

    col = pow(col, vec3(0.5));
    col = col * 0.5 + 0.5;

    fragColor = vec4(col, 1.0);
}