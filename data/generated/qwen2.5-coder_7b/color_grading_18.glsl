// HDR Gradient with Filmic Tonemapping
// By Qwen, created by Alibaba Cloud

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based gradient
    float t = iTime * 0.5;
    vec3 gradient = mix(vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), uv.x);
    gradient = mix(gradient, vec3(0.0, 1.0, 0.0), uv.y);
    gradient = mix(gradient, vec3(1.0, 1.0, 0.0), t);

    // Filmic Tonemapping
    vec3 filmic = gradient;
    filmic = max(filmic, vec3(0.0));
    filmic = (filmic * (6.2 * filmic + 0.5)) / (filmic * (6.2 * filmic + 1.7) + 1.0);

    // Output the final color
    fragColor = vec4(filmic, 1.0);
}