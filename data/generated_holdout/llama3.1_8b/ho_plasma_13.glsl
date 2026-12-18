void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Interference pattern
    float i = sin((uv.x + t) * freq) * sin((uv.y + t) * freq);

    // Color
    vec3 col = vec3(
        sin((uv.x + t) * 12.0 + i) * 0.5 + 0.5,
        sin((uv.y + t) * 12.0 + i) * 0.5 + 0.5,
        sin((uv.x + uv.y + t) * 12.0 + i) * 0.5 + 0.5
    );

    // Brightness
    float bright = sin(t * 10.0) * 0.5 + 0.5;

    // Final color
    col *= bright;

    // Output
    fragColor = vec4(col, 1.0);
}