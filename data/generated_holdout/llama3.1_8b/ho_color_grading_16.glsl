void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Vignette
    float vignette = 1.0 - length(uv - 0.5);
    vignette = smoothstep(0.1, 0.5, vignette);

    // Procedural gradient
    vec3 col = vec3(
        sin(iTime + uv.x * 10.0),
        cos(iTime + uv.y * 20.0),
        sin(iTime + uv.x * 5.0 + uv.y * 3.0)
    );

    // Tone mapping
    col = col / (col + 1.0);
    col = pow(col, vec3(1.0 / 2.2));

    // Combine with vignette
    col *= vignette;

    // Output to screen
    fragColor = vec4(col, 1.0);
}