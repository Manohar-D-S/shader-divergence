void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-dependent gradient
    float t = iTime * 0.1;
    vec3 col = vec3(
        sin((uv.x + t) * 3.14159),
        sin((uv.y + t) * 3.14159),
        sin((uv.x + uv.y + t) * 3.14159)
    );

    // Filmic tonemapping
    col = col / (col + 1.0);
    col = col * (col * 0.5 + 0.5);
    col = col * (col * 0.25 + 0.75);

    // Output HDR color
    fragColor = vec4(col, 1.0);
}