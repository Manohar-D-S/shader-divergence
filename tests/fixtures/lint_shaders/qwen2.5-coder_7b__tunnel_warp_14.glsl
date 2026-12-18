void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time varying pixel color
    vec3 col = vec3(0.0);

    // Polar coordinates
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float radius = length(uv - vec2(0.5, 0.5));

    // Twist factor
    float twist = sin(angle * 10.0 + iTime * 2.0) * 0.1;

    // Twisted polar coordinates
    vec2 twistedUv = vec2(
        radius * cos(angle + twist),
        radius * sin(angle + twist)
    ) + vec2(0.5, 0.5);

    // Color based on the twisted polar coordinates
    col = vec3(twistedUv, 0.0);

    // Output to screen
    fragColor = vec4(col, 1.0);
}