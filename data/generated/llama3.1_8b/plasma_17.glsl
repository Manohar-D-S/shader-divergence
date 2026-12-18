void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime * 0.1;

    // Plasma frequency
    float freq = 10.0;

    // Plasma amplitude
    float amp = 0.5;

    // Plasma phase
    float phase = sin(t * freq);

    // Interference pattern
    float inter = sin((uv.x + phase) * 10.0) * sin((uv.y + phase) * 10.0);

    // Color
    vec3 col = vec3(
        sin((uv.x + phase) * 20.0 + t * 0.1),
        sin((uv.y + phase) * 20.0 + t * 0.2),
        sin((uv.x + uv.y + phase) * 20.0 + t * 0.3)
    );

    // Final color
    fragColor = vec4(col * (1.0 - abs(inter)) + vec3(0.5, 0.5, 0.5) * abs(inter), 1.0);
}