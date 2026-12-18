void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    float time = iTime * 0.1;

    float a = atan(uv.x, uv.y);
    float b = length(uv);

    float ca = cos(a + time);
    float cb = sin(a + time);
    float sa = sin(a + time);
    float sb = cos(a + time);

    float x = b * ca;
    float y = b * sb;

    float z = 0.0;
    float c = 0.0;

    for (int i = 0; i < 64; i++) {
        float a2 = x * x - y * y;
        float b2 = 2.0 * (x * y);
        float c2 = x * x + y * y;

        float ca2 = cos(a2 + time);
        float cb2 = sin(a2 + time);
        float sa2 = sin(a2 + time);
        float sb2 = cos(a2 + time);

        x = a2 * ca2 - b2 * cb2;
        y = a2 * sa2 + b2 * sb2;
        z += c2;
        c += 1.0;

        if (c2 > 4.0) {
            break;
        }
    }

    float col = 0.0;
    if (c < 64.0) {
        col = 1.0 - (c / 64.0);
    }

    fragColor = vec4(vec3(col), 1.0);
}