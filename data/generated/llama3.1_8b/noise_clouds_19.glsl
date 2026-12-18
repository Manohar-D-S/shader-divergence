void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time offset for animation
    float time = iTime * 0.1;

    // Domain-warped noise parameters
    float freq = 10.0;
    float amp = 0.5;
    float oct = 6.0;

    // Calculate noise coordinates
    vec2 n = vec2(
        (uv.x + time) * freq,
        (uv.y + time) * freq
    );

    // Calculate noise value
    float noise = 0.0;
    for (int i = 0; i < int(oct); i++) {
        noise += snoise(n);
        n *= 2.0;
    }
    noise /= oct;

    // Apply domain warping
    vec2 d = vec2(
        (uv.x + time) * 2.0,
        (uv.y + time) * 2.0
    );
    noise = snoise(d) * 0.5 + 0.5;

    // Color calculation
    vec3 col = vec3(
        noise * amp,
        noise * amp,
        noise * amp
    );

    // Output color
    fragColor = vec4(col, 1.0);
}

// Simplex noise function
float snoise(vec2 p)
{
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    float a = dot(i, i);
    float b = dot(i, vec2(1.0, 1.0));
    float c = dot(i, vec2(2.0, 2.0));
    float d = dot(i, vec2(3.0, 3.0));

    float e = (c * 0.5) + (d * 0.25);
    float f1 = (b * 0.5) + (e * 0.25);
    float f2 = (a * 0.5) + (f1 * 0.25);

    return f2;
}