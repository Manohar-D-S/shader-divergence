void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;
    vec3 color = vec3(0.0);

    // Procedural Gradient
    float gradient = smoothstep(0.0, 1.0, uv.y * 0.5 + 0.5);
    color += vec3(gradient, 1.0 - gradient, 0.5) * 0.5;

    // Vignette
    float vignette = smoothstep(0.0, 1.0, length(uv) * 0.5);
    color *= vignette * 1.5;

    // Tone Mapping
    color = color / (color + vec3(1.0));

    // Output
    fragColor = vec4(color, 1.0);
}