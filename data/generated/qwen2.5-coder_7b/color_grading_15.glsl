void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    float t = iTime * 0.5;

    // Color grading
    vec3 color = vec3(0.0);
    color.r = sin(uv.x * 10.0 + t) * 0.5 + 0.5;
    color.g = cos(uv.y * 10.0 + t) * 0.5 + 0.5;
    color.b = sin(uv.x * 10.0 + uv.y * 10.0 + t) * 0.5 + 0.5;

    // Bloom-like glow
    float glow = smoothstep(0.4, 0.5, length(uv));
    color += glow * vec3(1.0, 1.0, 1.0);

    // Color grading
    color = pow(color, vec3(1.0 / 2.2));

    fragColor = vec4(color, 1.0);
}