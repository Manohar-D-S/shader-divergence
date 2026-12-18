void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime * 10.0;

    // Flicker frequency and amplitude
    float flicker = sin(time + uv.x * 10.0) * 0.5 + 0.5;

    // Color
    vec3 col = vec3(1.0, 0.5, 0.2);

    // Add some noise to the color
    col += sin(time + uv.y * 10.0) * 0.1;

    // Flicker the color
    col *= flicker;

    // Add some glow to the color
    col += vec3(0.2, 0.1, 0.0) * pow(flicker, 2.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}