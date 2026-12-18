void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Gradient colors
    vec3 color1 = vec3(0.2, 0.4, 0.6); // Darker color
    vec3 color2 = vec3(0.8, 0.9, 1.0); // Lighter color

    // Calculate gradient
    vec3 gradient = mix(color1, color2, uv.y);

    // Vignette effect
    float vignette = 1.0 - length(uv - 0.5) * 0.5;
    gradient *= vignette;

    // Tone mapping (simple Reinhard tone mapping)
    vec3 toneMapped = gradient / (gradient + 1.0);

    // Output final color
    fragColor = vec4(toneMapped, 1.0);
}