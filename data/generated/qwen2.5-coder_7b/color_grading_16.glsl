// GLSL Shader for Procedural Gradient with Tone Mapping and Vignette

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Procedural gradient
    vec3 gradient = vec3(0.0);
    float gradientScale = 10.0;
    for (float i = 0.0; i < 10.0; i++)
    {
        float offset = sin(uv.x * 10.0 + i * 3.14159 + t) * 0.5 + 0.5;
        gradient += vec3(offset, offset * 0.5, offset * 0.25);
    }
    gradient /= 10.0;

    // Tone mapping
    vec3 toneMapped = gradient * gradient * gradient; // Cubic tone mapping

    // Vignette
    float vignette = 1.0 - length(uv - 0.5) * 1.5;
    toneMapped *= vignette;

    // Output the final color
    fragColor = vec4(toneMapped, 1.0);
}