void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based animation
    float t = iTime * 0.5;

    // Color grading parameters
    vec3 colorGrading = vec3(0.5, 0.5, 0.5);
    vec3 bloomThreshold = vec3(0.5, 0.5, 0.5);
    vec3 bloomScale = vec3(1.5, 1.5, 1.5);

    // Create an animated pattern
    vec3 pattern = sin(uv.x * 10.0 + t) * cos(uv.y * 10.0 + t) * vec3(1.0, 0.5, 0.25);

    // Apply color grading
    vec3 color = pattern * colorGrading;

    // Create bloom effect
    vec3 bloom = vec3(0.0);
    for (int i = 0; i < 3; i++)
    {
        vec2 offset = vec2(sin(t + float(i)), cos(t + float(i))) * 0.01;
        vec3 sample = texture(iChannel0, uv + offset).rgb;
        bloom += sample * bloomScale;
    }

    // Combine color and bloom
    vec3 finalColor = color + bloom;

    // Output the final color
    fragColor = vec4(finalColor, 1.0);
}