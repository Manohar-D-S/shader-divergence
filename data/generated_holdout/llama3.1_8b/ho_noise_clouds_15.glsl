void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent frequency and amplitude
    float t = iTime * 0.1;
    float freq = 10.0 + sin(t * 0.1) * 5.0;
    float amp = 0.5 + sin(t * 0.2) * 0.5;

    // Domain warping
    vec2 p = vec2(uv.x, uv.y + sin(t * 0.5) * 0.1);
    float d = length(p) * 0.1;
    p = p * (1.0 + sin(d * 3.0) * 0.1);

    // Cloud noise
    float n = 0.0;
    for (int i = 0; i < 10; i++) {
        n += sin((p.x + i * 0.1) * freq) * amp;
        p.x += 0.1;
    }

    // Marbling
    n = n * 0.5 + 0.5;
    n = pow(n, 2.0);

    // Output
    fragColor = vec4(n, n, n, 1.0);
}