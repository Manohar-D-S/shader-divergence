void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    float t = iTime * 0.1;

    float r = 0.0;
    float a = 0.0;
    float s = 0.0;

    for (int i = 0; i < 10; i++) {
        r = length(uv);
        a = atan(uv.y, uv.x);
        s = sin(a * 10.0 + t + float(i));

        if (s > 0.0) {
            fragColor = vec4(1.0, 1.0, 1.0, 1.0);
            return;
        }

        r = sqrt(r);
        a = atan(uv.y, uv.x);
        s = sin(a * 10.0 + t + float(i));

        if (s > 0.0) {
            fragColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }
    }

    fragColor = vec4(0.0, 0.0, 0.0, 1.0);
}