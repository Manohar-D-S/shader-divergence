void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based offset
    float t = iTime * 0.01;

    // IFS parameters
    vec2 p = vec2(0.5, 0.5);
    vec2 c = vec2(0.5, 0.5);
    float s = 0.7;
    float r = 1.0;

    // IFS function
    vec2 f(vec2 z) {
        return (z - c) * s + c;
    }

    // Iterate IFS function
    vec2 z = p;
    for (int i = 0; i < 10; i++) {
        z = f(z);
        z = f(z);
    }

    // Kaleidoscope effect
    vec2 k = vec2(sin(t), cos(t));
    z = (z - c) * k + c;

    // Color
    float a = 0.5 + 0.5 * sin(t + z.x * 10.0);
    vec3 col = vec3(a, a, a);

    // Output
    fragColor = vec4(col, 1.0);
}