void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float frequency = 1.0;

    // Pulsing sine wave
    float sineWave = sin(uv.x * scale + time * frequency);
    float plasma = abs(sin(uv.y * scale + time * frequency * 1.2)) * 0.5 + 0.5;

    // Combine sine wave and plasma
    float color = (sineWave + plasma) * 0.5;

    // Clamp to avoid NaN and Inf
    color = clamp(color, 0.0, 1.0);

    // Output color
    fragColor = vec4(vec3(color), 1.0);
}