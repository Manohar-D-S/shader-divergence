void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float time = iTime * 0.1;

    // Frequency and amplitude for noise
    float freq = 10.0;
    float amp = 0.5;

    // Domain-warped noise function
    float noise(vec2 p) {
        vec2 i = floor(p);
        vec2 f = fract(p);
        f = f * f * (3.0 - 2.0 * f);

        float a = lerp(
            dot(i, i),
            dot(i, vec2(i.x + 1.0, i.y)),
            step(i.x + i.y, 0.0)
        );

        float b = lerp(
            dot(i, vec2(i.x, i.y + 1.0)),
            dot(i, vec2(i.x + 1.0, i.y + 1.0)),
            step(i.x + i.y, 0.0)
        );

        return mix(a, b, f.x);
    }

    // Marble-like pattern using domain-warped noise
    float marble = 0.0;
    for (int i = 0; i < 10; i++) {
        vec2 p = uv + vec2(sin(time + i * 0.1), cos(time + i * 0.1)) * freq;
        marble += noise(p) * amp;
    }

    // Color the marble
    vec3 col = vec3(marble);

    // Output the final color
    fragColor = vec4(col, 1.0);
}