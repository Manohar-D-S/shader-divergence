void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord/iResolution.xy;

    // Calculate frequency and amplitude for each color component
    float freq = 10.0 + sin(iTime * 0.1) * 2.0;
    float amp = 0.5 + sin(iTime * 0.2) * 0.5;

    // Calculate color components
    float r = sin(freq * uv.x + iTime * 0.3) * amp;
    float g = sin(freq * uv.y + iTime * 0.4) * amp;
    float b = sin(freq * (uv.x + uv.y) + iTime * 0.5) * amp;

    // Apply a plasma-like effect by adding a sinusoidal component to each color
    r += sin(freq * (uv.x + iTime * 0.6) + iTime * 0.7) * 0.2;
    g += sin(freq * (uv.y + iTime * 0.8) + iTime * 0.9) * 0.2;
    b += sin(freq * (uv.x + uv.y + iTime * 1.0) + iTime * 1.1) * 0.2;

    // Ensure color values are within valid range
    r = clamp(r, 0.0, 1.0);
    g = clamp(g, 0.0, 1.0);
    b = clamp(b, 0.0, 1.0);

    // Output final color
    fragColor = vec4(r, g, b, 1.0);
}