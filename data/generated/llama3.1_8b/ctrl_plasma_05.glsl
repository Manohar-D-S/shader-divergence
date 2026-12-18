void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate the interference pattern
    float p = sin((uv.x + t) * freq) * sin((uv.y + t) * freq);

    // Color calculation
    vec3 col = vec3(
        sin(p + t) * 0.5 + 0.5, // Red
        sin(p + t + 3.14) * 0.5 + 0.5, // Green
        sin(p + t + 6.28) * 0.5 + 0.5 // Blue
    );

    // Output the final color
    fragColor = vec4(col, 1.0);
}