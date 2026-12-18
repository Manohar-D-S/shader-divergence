void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Vignette
    float vignette = 1.0 - length(uv - 0.5) * 2.0;

    // Gradient
    vec3 col = mix(vec3(0.0), vec3(1.0), uv.y);

    // Tone mapping
    col = col / (col + 0.1);

    // Apply vignette
    col *= vignette;

    // Output
    fragColor = vec4(col, 1.0);
}