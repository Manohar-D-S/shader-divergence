void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based shimmering effect
    float time = iTime * 0.5;

    // Caustics effect
    float caustics = sin(uv.x * 10.0 + time) * sin(uv.y * 10.0 + time) * 0.5 + 0.5;

    // Shimmering effect
    float shimmer = sin(uv.x * 20.0 + time * 2.0) * sin(uv.y * 20.0 + time * 2.0) * 0.5 + 0.5;

    // Combine effects
    vec3 color = vec3(0.0, 0.0, 1.0) * caustics * shimmer;

    // Output the color
    fragColor = vec4(color, 1.0);
}