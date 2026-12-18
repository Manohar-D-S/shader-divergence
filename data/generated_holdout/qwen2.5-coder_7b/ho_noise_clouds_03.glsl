void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Center the origin at the center of the screen

    // Time-based domain warping
    float time = iTime * 0.5;
    uv.x += sin(uv.y * 10.0 + time) * 0.1;
    uv.y += cos(uv.x * 10.0 + time) * 0.1;

    // Marbled noise
    float noise = 0.0;
    float scale = 100.0;
    for (int i = 0; i < 8; i++)
    {
        float scale = scale * 0.5;
        vec2 offset = vec2(sin(uv.x * scale + time), cos(uv.y * scale + time)) * 0.1;
        noise += fract(sin(dot(uv + offset, vec2(12.9898, 78.233))) * 43758.5453);
    }
    noise = (noise - 0.5) * 2.0;

    // Color mapping
    vec3 color = vec3(0.0);
    color.r = abs(noise) * 0.5 + 0.5;
    color.g = abs(noise) * 0.5 + 0.5;
    color.b = abs(noise) * 0.5 + 0.5;

    // Output the final color
    fragColor = vec4(color, 1.0);
}