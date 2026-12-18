void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Sine wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Plasma field
    float plasma = sin((uv.x + t) * freq) * amp;

    // Color
    vec3 col = vec3(plasma);

    // Add some noise to the plasma field
    float noise = sin((uv.y + t) * 10.0) * 0.1;
    col += vec3(noise);

    // Add some glow to the plasma field
    float glow = sin((uv.x + t) * 5.0) * 0.2;
    col += vec3(glow);

    // Output the final color
    fragColor = vec4(col, 1.0);
}