void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv.x -= 0.5;
    uv.y -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based animation
    float time = iTime * 0.5;

    // Flame parameters
    float scale = 0.5;
    float speed = 0.5;
    float intensity = 0.5;

    // Calculate flame height
    float flameHeight = sin(uv.x * scale + time * speed) * intensity;

    // Distance from the center
    float dist = length(uv);

    // Flame color
    vec3 color = vec3(1.0, 0.5, 0.0);
    color *= smoothstep(0.0, 0.1, dist);
    color *= smoothstep(0.0, 0.2, abs(uv.y - flameHeight));

    // Fade out at the edges
    color *= smoothstep(0.95, 1.0, dist);

    // Output the final color
    fragColor = vec4(color, 1.0);
}