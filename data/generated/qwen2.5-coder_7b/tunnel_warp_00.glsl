void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float t = iTime * 0.5;
    float scale = 10.0 + sin(t) * 2.0;

    // Create a radial gradient
    vec2 center = uv - 0.5;
    float dist = length(center);
    float gradient = smoothstep(0.2, 0.3, dist);

    // Create a pulsating effect
    float pulse = sin(t * 2.0) * 0.5 + 0.5;

    // Create a neon color
    vec3 neonColor = vec3(0.0, 1.0, 1.0) * pulse;

    // Apply the gradient and neon color
    vec3 color = neonColor * gradient;

    // Output the final color
    fragColor = vec4(color, 1.0);
}