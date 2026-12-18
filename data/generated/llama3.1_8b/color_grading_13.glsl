void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and resolution
    float time = iTime;
    vec2 res = iResolution.xy;

    // Chromatic aberration
    vec3 col = texture2D(iChannel0, uv).rgb;
    col += vec3(
        sin((uv.x + time) * 10.0),
        sin((uv.y + time) * 10.0),
        sin((uv.x + uv.y + time) * 10.0)
    ) * 0.1;

    // Film grain
    col += vec3(
        sin((uv.x + time) * 100.0),
        sin((uv.y + time) * 100.0),
        sin((uv.x + uv.y + time) * 100.0)
    ) * 0.01;

    // Output
    fragColor = vec4(col, 1.0);
}