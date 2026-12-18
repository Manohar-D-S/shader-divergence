void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Plasma frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate plasma color
    float plasma = sin((uv.x + t) * freq) * amp;
    plasma += sin((uv.y + t) * freq) * amp;
    plasma += sin((uv.x + uv.y + t) * freq) * amp;

    // Dim the plasma
    plasma *= 0.2;

    // Add some noise to the plasma
    plasma += sin((uv.x * 10.0 + t) * 0.1) * 0.1;
    plasma += sin((uv.y * 10.0 + t) * 0.1) * 0.1;

    // Output the plasma color
    fragColor = vec4(plasma, plasma, plasma, 1.0);
}