// Shadertoy: Kaleidoscopic IFS Fractal

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent offset
    float t = iTime * 0.1;
    vec2 offset = vec2(sin(t), cos(t));

    // IFS fractal parameters
    vec2 p = vec2(0.5, 0.5);
    vec2 s = vec2(0.5, 0.5);
    vec2 r = vec2(0.5, 0.5);
    vec2 i = vec2(0.5, 0.5);

    // Animation parameters
    float a = sin(t);
    float b = cos(t);

    // Kaleidoscopic IFS fractal
    vec2 k = p;
    for (int i = 0; i < 10; i++) {
        k = k * s + r * (k * i + offset);
        k = k * s + r * (k * i + offset);
        k = k * s + r * (k * i + offset);
    }

    // Color calculation
    vec3 col = vec3(0.0);
    for (int i = 0; i < 10; i++) {
        col += vec3(sin(k.x * a + i * 0.1), sin(k.y * b + i * 0.1), sin(k.x * a + k.y * b + i * 0.1));
    }

    // Output
    fragColor = vec4(col, 1.0);
}