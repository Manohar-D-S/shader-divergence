void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Plasma frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate plasma pattern
    float plasma = sin((uv.x + time) * freq) * amp;

    // Add some noise to the plasma pattern
    plasma += sin((uv.y + time) * freq) * 0.1;

    // Color the plasma
    vec3 col = vec3(plasma);

    // Add some glow effect
    col += vec3(0.1, 0.2, 0.3) * pow(plasma, 2.0);

    // Output the final color
    fragColor = vec4(col, 1.0);
}