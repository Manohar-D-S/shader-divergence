void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5;
    float scale = 1.0 + sin(t) * 0.5;
    float speed = 1.0 + cos(t) * 0.5;

    // Warp effect
    uv -= 0.5;
    uv.x *= scale;
    uv.y *= scale;
    uv += 0.5;

    // Distortion effect
    uv.x += sin(uv.y * 10.0 + t) * 0.02;
    uv.y += cos(uv.x * 10.0 + t) * 0.02;

    // Color gradient
    vec3 color = vec3(0.0);
    color.r = smoothstep(0.0, 0.5, abs(uv.x));
    color.g = smoothstep(0.0, 0.5, abs(uv.y));
    color.b = smoothstep(0.0, 0.5, length(uv));

    // Final output
    fragColor = vec4(color, 1.0);
}