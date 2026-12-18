void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float time = iTime * 0.5;

    // Distance from the center
    float dist = length(uv - 0.5);

    // Ripple effect
    float ripple = sin(dist * 10.0 - time) * 0.1;

    // Final color
    vec3 color = vec3(0.0, 0.0, 1.0) * (1.0 - ripple);

    // Output the color
    fragColor = vec4(color, 1.0);
}