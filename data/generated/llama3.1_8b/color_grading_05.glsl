void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float time = iTime * 0.1;

    // Chromatic aberration
    vec3 col = vec3(
        texture2D(iChannel0, uv + vec2(0.0, 0.0)).r,
        texture2D(iChannel0, uv + vec2(0.0, 0.0)).g + sin(time + uv.y * 10.0) * 0.1,
        texture2D(iChannel0, uv + vec2(0.0, 0.0)).b + sin(time + uv.y * 10.0) * 0.1
    );

    // Film grain
    col += texture2D(iChannel0, uv + vec2(0.0, 0.0)).rgb * 0.01 * sin(time + uv.y * 10.0);

    // Output to screen
    fragColor = vec4(col, 1.0);
}