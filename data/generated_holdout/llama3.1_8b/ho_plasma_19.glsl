void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Shift the plasma
    uv.x += sin(t + uv.y * 10.0) * 0.1;

    // Plasma effect
    float plasma = sin((uv.x + uv.y * 10.0 + t) * 3.14) * 0.5 + 0.5;

    // Color
    vec3 col = vec3(plasma, plasma, plasma);

    // Output
    fragColor = vec4(col, 1.0);
}