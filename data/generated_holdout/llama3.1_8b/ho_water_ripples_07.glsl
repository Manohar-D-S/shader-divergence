void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time and frequency
    float t = iTime * 0.1;
    float freq = 10.0;

    // Wave parameters
    float amp = 0.5;
    float speed = 0.5;

    // Calculate wave height
    float waveHeight = amp * sin((uv.x + t * speed) * freq);

    // Calculate wave normal
    vec2 waveNormal = vec2(
        cos((uv.x + t * speed) * freq),
        sin((uv.x + t * speed) * freq)
    );

    // Calculate wave color
    vec3 waveColor = vec3(
        0.2 + 0.8 * sin((uv.x + t * speed) * freq),
        0.2 + 0.8 * sin((uv.x + t * speed) * freq + 3.14),
        0.2 + 0.8 * sin((uv.x + t * speed) * freq + 6.28)
    );

    // Combine wave color and normal
    vec3 col = waveColor + waveNormal * 0.5;

    // Output the final color
    fragColor = vec4(col, 1.0);
}