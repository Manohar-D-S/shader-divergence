void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (fragCoord - iResolution.xy / 2.0) / iResolution.y;
    vec2 c = vec2(0.0);

    // IFS parameters
    vec2 p1 = vec2(0.5, 0.0);
    vec2 p2 = vec2(-0.5, 0.0);
    vec2 p3 = vec2(0.0, 0.5);
    vec2 p4 = vec2(0.0, -0.5);
    float r1 = 0.5;
    float r2 = 0.5;
    float r3 = 0.5;
    float r4 = 0.5;
    float a1 = 0.0;
    float a2 = 0.0;
    float a3 = 0.0;
    float a4 = 0.0;

    // Symmetry
    vec2 s = vec2(sin(iTime), cos(iTime));

    // IFS iteration
    for (int i = 0; i < 10; i++) {
        vec2 d = abs(c - p1) < r1 ? p1 : abs(c - p2) < r2 ? p2 : abs(c - p3) < r3 ? p3 : p4;
        c = (c + d) * s;
    }

    // Color
    vec3 col = vec3(0.0);
    col += sin(c.x * 10.0 + iTime) * 0.5;
    col += sin(c.y * 10.0 + iTime) * 0.5;

    fragColor = vec4(col, 1.0);
}