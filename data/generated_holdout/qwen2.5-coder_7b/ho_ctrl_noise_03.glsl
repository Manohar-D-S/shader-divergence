void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv -= 0.5;
    uv.x *= iResolution.x / iResolution.y;

    // Time-based noise parameters
    float t = iTime * 0.5;
    float scale = 10.0 + sin(t) * 5.0;

    // Domain warping
    vec2 p = uv * scale;
    p.x += sin(p.y * 10.0 + t) * 0.1;
    p.y += cos(p.x * 10.0 + t) * 0.1;

    // Marbled cloud noise
    float noise = fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
    noise = smoothstep(0.2, 0.8, noise);

    // Color
    vec3 color = vec3(noise);
    color = mix(vec3(1.0, 1.0, 1.0), vec3(0.8, 0.8, 1.0), noise);

    // Output
    fragColor = vec4(color, 1.0);
}