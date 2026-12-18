uniform vec2 iResolution;
uniform float iTime;

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;

    // Map UV to a 2D grid
    vec2 p = uv * 2.0 - 1.0;

    // Calculate the distance from the center
    float d = length(p);

    // Calculate the frequency and amplitude of the pattern
    float freq = 10.0 + sin(iTime * 0.1) * 2.0;
    float amp = 0.5 + sin(iTime * 0.01) * 0.5;

    // Calculate the color of the pattern
    vec3 col = vec3(
        sin(freq * d + iTime * 0.1) * amp,
        sin(freq * d + iTime * 0.2) * amp,
        sin(freq * d + iTime * 0.3) * amp
    );

    // Add some noise to the color
    col += 0.1 * sin(iTime * 0.1 + p.x * 10.0 + p.y * 20.0);

    // Add some glow to the color
    col += 0.5 * sin(iTime * 0.01 + p.x * 2.0 + p.y * 4.0);

    // Clamp the color to the valid range
    col = clamp(col, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}