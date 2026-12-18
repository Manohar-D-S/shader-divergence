void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Color grading parameters
    vec3 color = vec3(0.0);
    vec3 bloom = vec3(0.0);

    // Generate animated pattern
    for (int i = 0; i < 10; i++)
    {
        float angle = float(i) * 0.3141592653589793;
        float radius = float(i) * 0.05 + sin(t + angle) * 0.05;
        vec2 p = uv - vec2(0.5);
        float d = length(p) - radius;
        float a = smoothstep(0.0, 0.01, d);
        color += vec3(0.5, 0.2, 0.1) * a * sin(t + angle * 2.0);
    }

    // Apply bloom-like effect
    bloom = color * color * 0.5;
    color += bloom;

    // Color grading
    color = pow(color, vec3(1.0 / 2.2));

    // Set the output color
    fragColor = vec4(color, 1.0);
}