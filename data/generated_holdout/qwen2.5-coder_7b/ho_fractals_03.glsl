out vec4 fragColor;
in vec2 fragCoord;

uniform float iTime;
uniform vec2 iResolution;

// Function to map a point to the kaleidoscope
vec2 kaleidoscope(vec2 p, int n) {
    float angle = 2.0 * pi / float(n);
    vec2 result = p;
    for (int i = 0; i < n; i++) {
        vec2 rotated = vec2(cos(angle * float(i)) * p.x - sin(angle * float(i)) * p.y,
                            sin(angle * float(i)) * p.x + cos(angle * float(i)) * p.y);
        result = min(result, abs(rotated));
    }
    return result;
}

// Function to calculate the distance to the fractal
float distanceToFractal(vec2 p) {
    const int iterations = 128;
    float scale = 1.0;
    float d = 0.0;
    for (int i = 0; i < iterations; i++) {
        p = kaleidoscope(p, 3); // Symmetry order
        p *= scale;
        d += length(p);
        scale *= 0.5;
    }
    return d;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float d = distanceToFractal(uv);
    float color = smoothstep(0.0, 0.01, d);

    fragColor = vec4(vec3(color), 1.0);
}