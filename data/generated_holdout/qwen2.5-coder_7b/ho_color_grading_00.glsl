void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Center the origin at the center of the screen

    // Time-based gradient
    float t = iTime * 0.5;
    float gradient = sin(uv.x * 10.0 + t) * cos(uv.y * 10.0 + t) * 0.5 + 0.5;

    // Vignette effect
    float vignette = 1.0 - length(uv) * 0.5;

    // Tone mapping
    float toneMapped = pow(gradient * vignette, 1.0 / 2.2);

    // Output color
    fragColor = vec4(vec3(toneMapped), 1.0);
}