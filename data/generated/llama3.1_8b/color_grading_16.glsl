void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Gradient
    vec3 col = vec3(
        sin((uv.x + t) * 10.0),
        sin((uv.y + t) * 10.0),
        sin((uv.x + uv.y + t) * 10.0)
    );

    // Tone mapping
    col = col / (col + 1.0);

    // Vignette
    float vignette = 1.0 - length(uv) * 2.0;
    col *= vignette;

    // Output
    fragColor = vec4(col, 1.0);
}