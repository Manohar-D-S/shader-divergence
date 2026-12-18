void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based gradient
    float gradient = sin(uv.x * 10.0 + iTime) * cos(uv.y * 10.0 + iTime) * 0.5 + 0.5;

    // Tone mapping
    gradient = pow(gradient, 1.0 / 2.2); // sRGB gamma correction

    // Vignette
    vec2 center = uv - 0.5;
    float vignette = 1.0 - dot(center, center) * 1.5;

    // Combine gradient, tone mapping, and vignette
    fragColor = vec4(vec3(gradient * vignette), 1.0);
}