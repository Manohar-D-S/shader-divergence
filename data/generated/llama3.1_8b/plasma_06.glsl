void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.01;

    // Swirling pattern
    float swirl = sin((uv.x + t) * 10.0) * sin((uv.y + t) * 10.0);

    // Plasma effect
    float plasma = sin(swirl * 10.0) * 0.5 + 0.5;

    // Color
    vec3 col = vec3(
        sin((plasma + t) * 10.0) * 0.5 + 0.5,
        sin((plasma + t + 1.0) * 10.0) * 0.5 + 0.5,
        sin((plasma + t + 2.0) * 10.0) * 0.5 + 0.5
    );

    // Output
    fragColor = vec4(col, 1.0);
}