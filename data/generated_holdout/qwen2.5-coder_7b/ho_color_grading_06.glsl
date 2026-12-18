// Filmic Tonemapped HDR Gradient Shader
// By Qwen

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based gradient
    float t = iTime * 0.5;
    vec3 gradient = vec3(
        sin(uv.x * 10.0 + t) * 0.5 + 0.5,
        sin(uv.y * 10.0 + t) * 0.5 + 0.5,
        sin(uv.x * 10.0 + uv.y * 10.0 + t) * 0.5 + 0.5
    );

    // Filmic tonemapping
    vec3 filmic = gradient * gradient * 2.0 - gradient * 3.0 + 1.0;
    filmic = max(filmic, 0.0);
    filmic = filmic / (filmic + 0.5);

    // Output the tonemapped color
    fragColor = vec4(filmic, 1.0);
}