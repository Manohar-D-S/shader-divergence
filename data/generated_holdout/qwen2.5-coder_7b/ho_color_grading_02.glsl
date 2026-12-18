void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;
    uv = uv * 2.0 - 1.0; // Convert to [-1, 1] range

    // Time-based gradient
    float t = iTime * 0.5; // Adjust the speed of the gradient
    float gradient = sin(uv.x * 10.0 + t) * cos(uv.y * 10.0 + t) * 0.5 + 0.5;

    // Filmic tonemapping
    gradient = max(gradient, 0.0);
    gradient = (gradient * (1.0 + gradient * 2.51) - gradient * gradient * 0.03) / (1.0 + gradient * 2.43);

    // Convert to color
    vec3 color = vec3(gradient);

    // Apply gamma correction
    color = pow(color, vec3(1.0 / 2.2));

    // Output the final color
    fragColor = vec4(color, 1.0);
}