void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Swirling pattern
    float swirl = sin((uv.x + time) * 10.0) * 0.5 + 0.5;

    // Color
    vec3 col = vec3(
        sin((uv.y + time) * 10.0 + swirl * 3.14) * 0.5 + 0.5,
        sin((uv.y + time) * 10.0 + swirl * 2.71) * 0.5 + 0.5,
        sin((uv.y + time) * 10.0 + swirl * 1.61) * 0.5 + 0.5
    );

    // Output
    fragColor = vec4(col, 1.0);
}