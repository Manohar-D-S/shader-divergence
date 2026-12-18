void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    vec2 c = vec2(0.0, 0.0);
    vec2 z = vec2(0.0, 0.0);
    float i = 0.0;

    c.x = uv.x * 3.5 - 2.5;
    c.y = uv.y * 2.0 - 1.0;

    for (i = 0.0; i < 256.0; i++) {
        z.x = z.x * z.x - z.y * z.y + c.x;
        z.y = 2.0 * z.x * z.y + c.y;
        if (z.x * z.x + z.y * z.y > 4.0) {
            break;
        }
    }

    float a = i / 256.0;
    vec3 col = vec3(a, a, a);
    fragColor = vec4(col, 1.0);
}