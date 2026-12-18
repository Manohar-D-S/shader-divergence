void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    float a = atan(uv.x, uv.y);
    float r = length(uv);
    float b = 0.0;

    for (int i = 0; i < 100; i++) {
        b = pow(r, 2.0);
        r = pow(abs(r - 1.0), 2.0) + b;
        a += 1.0;
    }

    vec3 col = vec3(
        sin(a + iTime * 0.1),
        cos(a + iTime * 0.1),
        sin(a + iTime * 0.1)
    );

    col = pow(col, vec3(1.0 / 2.2));
    col = mix(col, vec3(0.0), smoothstep(0.0, 0.1, r));

    fragColor = vec4(col, 1.0);
}