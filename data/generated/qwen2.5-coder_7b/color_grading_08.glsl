void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based gradient
    float t = iTime * 0.5;
    vec3 gradient = vec3(
        sin(uv.x * 10.0 + t),
        cos(uv.y * 10.0 + t),
        sin(uv.x * 10.0 + uv.y * 10.0 + t)
    );

    // Tone mapping
    gradient = gradient * gradient * gradient; // Cubic tone mapping

    // Vignette
    float vignette = smoothstep(0.8, 1.0, length(uv - 0.5));
    gradient *= vignette;

    // Output the final color
    fragColor = vec4(gradient, 1.0);
}