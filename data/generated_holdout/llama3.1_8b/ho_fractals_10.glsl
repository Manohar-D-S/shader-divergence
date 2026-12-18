void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord/iResolution.xy;
    vec2 c = vec2(uv.x, uv.y);
    vec2 z = vec2(0.0, 0.0);
    float i = 0.0;

    for (i = 0.0; i < 256.0; i++) {
        z = vec2(z.x*z.x - z.y*z.y, 2.0*z.x*z.y);
        c = vec2(c.x + 0.1, c.y + 0.1);
        if (length(z) > 2.0) {
            break;
        }
    }

    float col = 0.0;
    if (i < 256.0) {
        col = 1.0 - (i / 256.0);
    }

    vec3 col3 = vec3(col, col, col);
    fragColor = vec4(col3, 1.0);
}