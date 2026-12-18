void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time variable
    float time = iTime * 0.1;

    // Calculate wave frequency and amplitude
    float freq = 10.0;
    float amp = 0.1;

    // Calculate wave offset
    float offset = sin(time + uv.x * freq) * amp;

    // Calculate wave height
    float height = sin(time + uv.y * freq) * amp;

    // Combine wave offset and height to get final wave position
    vec2 wavePos = vec2(uv.x + offset, uv.y + height);

    // Calculate distance from center
    float dist = length(wavePos - vec2(0.5));

    // Calculate wave color
    vec3 col = vec3(sin(dist * 10.0 + time) * 0.5 + 0.5);

    // Output final color
    fragColor = vec4(col, 1.0);
}