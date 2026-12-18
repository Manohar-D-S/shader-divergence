void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based flickering
    float time = iTime * 0.5;
    float flicker = sin(time + uv.x * 10.0 + uv.y * 10.0) * 0.5 + 0.5;

    // Flame color and brightness
    vec3 flameColor = vec3(1.0, 0.5, 0.0);
    float brightness = sin(time + uv.x * 20.0 + uv.y * 20.0) * 0.5 + 0.5;
    brightness *= flicker;

    // Add some noise for a more realistic effect
    float noise = fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
    brightness += noise * 0.1;

    // Combine everything
    fragColor = vec4(flameColor * brightness, 1.0);
}