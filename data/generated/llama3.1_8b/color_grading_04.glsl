void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Gradient calculation
    vec3 col = mix(vec3(0.0), vec3(1.0), uv.x);

    // Tone mapping (Reinhard's tone mapping)
    col = col / (col + 1.0);

    // Vignette calculation
    float vignette = 1.0 - length(uv - 0.5) * 2.0;
    col *= vignette;

    // Apply a slight color shift to the gradient
    col = mix(col, vec3(0.5, 0.7, 0.9), 0.5);

    // Output the final color
    fragColor = vec4(col, 1.0);
}