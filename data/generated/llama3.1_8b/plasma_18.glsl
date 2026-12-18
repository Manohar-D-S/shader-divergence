void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime;

    // Swirling effect
    float swirl = sin((uv.x + time) * 10.0) * 0.5 + 0.5;

    // Rainbow colors
    vec3 col = vec3(
        sin((uv.y + time) * 12.0 + swirl * 3.14) * 0.5 + 0.5,
        sin((uv.y + time) * 13.0 + swirl * 3.14) * 0.5 + 0.5,
        sin((uv.y + time) * 14.0 + swirl * 3.14) * 0.5 + 0.5
    );

    // Plasma effect
    col = mix(col, vec3(1.0), sin((uv.x + time) * 15.0 + swirl * 3.14) * 0.5 + 0.5);

    // Output the final color
    fragColor = vec4(col, 1.0);
}