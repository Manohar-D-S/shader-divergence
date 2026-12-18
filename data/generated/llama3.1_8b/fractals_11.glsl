#ifdef GL_ES_VERSION_2_0
precision highp float;
#endif

uniform vec2 iResolution;
uniform float iTime;

float rand(vec2 n) {
    return fract(sin(dot(n, vec2(12.9898, 4.1414))) * 43758.5453);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    float a = rand(i);
    float b = rand(i + vec2(1.0, 0.0));
    float c = rand(i + vec2(0.0, 1.0));
    float d = rand(i + vec2(1.0, 1.0));

    return mix(a, b, f.x) + (c - a) * f.y * (1.0 - f.x) + (d - b) * f.x * f.y;
}

float octaves(vec2 p, float lacunarity, float gain, int octs) {
    float freq = 1.0;
    float amp = 1.0;
    float sum = 0.0;

    for (int i = 0; i < octs; i++) {
        sum += amp * noise(p * freq);
        freq *= lacunarity;
        amp *= gain;
    }

    return sum;
}

float mandelbrot(vec2 c, vec2 center, float r, float maxIter) {
    vec2 z = c - center;
    float a = dot(z, z);
    float b = 0.0;

    for (int i = 0; i < maxIter; i++) {
        float temp = b * b - a + c.x;
        a = b * b + c.y;
        b = temp;
        if (a > 4.0) return i;
    }

    return maxIter;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    vec2 center = vec2(0.0, 0.0);
    float r = 1.5;
    float maxIter = 128.0;

    vec2 p = uv * 2.0 - 1.0;
    p.x *= 2.0;

    float t = iTime * 0.1;
    p += vec2(sin(t), cos(t));

    float d = octaves(p, 2.0, 0.5, 6);
    float m = mandelbrot(p, center, r, maxIter);

    vec3 col = vec3(0.0);
    if (m < maxIter) {
        col = vec3(1.0, 0.0, 0.0);
    } else {
        col = vec3(0.0, 0.0, 1.0);
    }

    col = mix(col, vec3(1.0), d);

    fragColor = vec4(col, 1.0);
}