void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Scale and position the flame
    uv.y *= 2.0;

    // Flame color
    vec3 col = vec3(1.0);

    // Flame shape
    float f = sin((uv.x + iTime) * 10.0) * 0.5 + 0.5;
    col *= f;

    // Flame animation
    col += vec3(sin((uv.y + iTime) * 5.0) * 0.5 + 0.5, sin((uv.y + iTime) * 5.0 + 3.14) * 0.5 + 0.5, sin((uv.y + iTime) * 5.0 + 6.28) * 0.5 + 0.5);

    // Burnt edges
    float e = smoothstep(0.7, 1.0, f);
    col *= e;

    // Output the final color
    fragColor = vec4(col, 1.0);
}