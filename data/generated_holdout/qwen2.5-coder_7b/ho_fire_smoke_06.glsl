void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.x -= 0.5;
    uv.y -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    float f = fract(t);
    float a = f * 3.14159 * 2.0;
    float s = sin(a);
    float c = cos(a);

    uv.x = uv.x * c - uv.y * s;
    uv.y = uv.x * s + uv.y * c;

    uv.x += 0.5;
    uv.y += 0.5;

    float r = length(uv - vec2(0.5, 0.5));
    float g = r * 2.0 - 1.0;
    float b = r * 3.0 - 1.0;

    g = smoothstep(0.0, 0.5, g);
    b = smoothstep(0.0, 0.5, b);

    g = pow(g, 2.0);
    b = pow(b, 2.0);

    g = clamp(g, 0.0, 1.0);
    b = clamp(b, 0.0, 1.0);

    fragColor = vec4(r, g, b, 1.0);
}