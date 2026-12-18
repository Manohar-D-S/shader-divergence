void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float time = iTime * 0.5;
    float scale = 10.0;
    float intensity = 0.5;

    // Pulsing sine wave
    float sineWave = sin(uv.x * scale + time) * intensity;
    float plasma = sin(uv.y * scale + time * 0.75) * intensity;

    // Combine sine waves
    float color = sineWave * plasma;

    // Color mapping
    vec3 col = vec3(0.5 + 0.5 * sin(color * 10.0 + time), 0.5 + 0.5 * cos(color * 10.0 + time), 0.5 + 0.5 * sin(color * 10.0 + time + 2.0));

    // Fade out at edges
    float fade = smoothstep(-0.1, 0.1, length(uv));
    col *= fade;

    fragColor = vec4(col, 1.0);
}