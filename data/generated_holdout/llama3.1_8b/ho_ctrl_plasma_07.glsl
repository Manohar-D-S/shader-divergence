void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 0.1;

    // Shift the plasma
    uv.x += sin(time + uv.y * 10.0) * 0.01;

    // Plasma effect
    float plasma = sin((uv.x + uv.y * 10.0) * 3.14159) * 0.5 + 0.5;

    // Color
    vec3 col = vec3(plasma, plasma, plasma);

    // Dim the plasma
    col *= 0.5;

    // Output
    fragColor = vec4(col, 1.0);
}