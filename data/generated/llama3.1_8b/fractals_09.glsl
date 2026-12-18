uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    float cReal = 0.0;
    float cImag = 0.0;

    vec2 center = vec2(0.0, 0.0);

    float r = length(uv - center);
    float a = atan(uv.y, uv.x);

    float ca = cos(a);
    float sa = sin(a);

    float cReal = 0.5 * (ca + 1.0);
    float cImag = 0.5 * (sa + 1.0);

    float zReal = 0.0;
    float zImag = 0.0;

    float maxIter = 256.0;

    float iter = 0.0;

    for (float i = 0.0; i < maxIter; i++) {
        float zReal2 = zReal * zReal - zImag * zImag + cReal;
        float zImag2 = 2.0 * zReal * zImag + cImag;

        if (zReal2 + zImag2 > 4.0) {
            break;
        }

        zReal = zReal2;
        zImag = zImag2;

        iter = i;
    }

    float color = 0.0;

    if (iter < maxIter) {
        color = float(iter) / maxIter;
    } else {
        color = 1.0;
    }

    color = 1.0 - color;

    color = color * 0.5 + 0.5;

    fragColor = vec4(vec3(color), 1.0);
}