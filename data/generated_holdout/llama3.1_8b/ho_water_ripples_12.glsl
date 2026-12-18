void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime;

    // Calculate wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.1;

    // Calculate wave offset
    float offset = sin(time * freq) * amp;

    // Calculate wave position
    float wavePos = length(uv - 0.5) * 2.0;

    // Calculate wave height
    float waveHeight = sin(wavePos * freq + offset) * amp;

    // Calculate final color
    vec3 col = vec3(waveHeight);

    // Output to screen
    fragColor = vec4(col, 1.0);
}