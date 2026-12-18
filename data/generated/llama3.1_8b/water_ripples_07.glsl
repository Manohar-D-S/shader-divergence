void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float time = iTime;

    // Frequency and amplitude
    float freq = 10.0;
    float amp = 0.5;

    // Calculate wave height
    float waveHeight = sin((uv.x + time) * freq) * amp;

    // Calculate wave normal
    vec2 waveNormal = vec2(
        cos((uv.x + time) * freq),
        sin((uv.x + time) * freq)
    );

    // Calculate wave position
    vec2 wavePos = uv + waveNormal * waveHeight;

    // Calculate wave color
    vec3 waveColor = vec3(
        sin((uv.x + time) * freq + 0.5),
        sin((uv.y + time) * freq + 1.0),
        sin((uv.x + time) * freq + 1.5)
    );

    // Output the final color
    fragColor = vec4(waveColor, 1.0);
}