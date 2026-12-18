#ifdef GL_ES
precision highp float;
#endif

uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;
    uv -= 0.5;
    uv *= 2.0;

    vec3 col = vec3(0.0);

    float t = iTime * 0.1;
    float freq = 10.0;
    float amp = 1.0;

    for (int i = 0; i < 10; i++) {
        float f = freq * i;
        float a = amp * i;
        float r = sin(f * uv.x + t) * a;
        float g = sin(f * uv.y + t) * a;
        float b = sin(f * (uv.x + uv.y) + t) * a;

        col += vec3(r, g, b);
    }

    col = pow(col, vec3(0.5));
    col = col * 1.5;

    fragColor = vec4(col, 1.0);
}