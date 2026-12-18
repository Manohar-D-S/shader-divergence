void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    float time = iTime * 0.1;

    vec2 z = vec2(0.0);
    for (int i = 0; i < 64; i++) {
        z = abs(z * z - uv);
        z = z * 2.0 - uv;
    }

    vec3 col = vec3(0.0);
    col += sin(z.x * 10.0 + time) * 0.5;
    col += sin(z.y * 10.0 + time) * 0.5;
    col += sin(z.x * 20.0 + time) * 0.2;
    col += sin(z.y * 20.0 + time) * 0.2;

    col = pow(col, vec3(0.5));
    col = 1.0 - col;

    fragColor = vec4(col, 1.0);
}