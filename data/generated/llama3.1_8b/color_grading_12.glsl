void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Procedural gradient
    vec3 col = mix(vec3(0.0), vec3(1.0), sin(uv.x * 10.0 + t));
    col = mix(col, vec3(0.0), sin(uv.y * 10.0 + t));

    // Tone mapping
    col = col / (col + 1.0);

    // Vignette
    float vignette = 1.0 - length(uv) * 2.0;
    col *= vignette;

    // Output
    fragColor = vec4(col, 1.0);
}