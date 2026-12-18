void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time-based parameters
    float time = iTime * 0.5;

    // Caustic effect parameters
    float causticScale = 10.0;
    float causticIntensity = 0.5;

    // Calculate the caustic effect
    vec2 causticUV = uv * causticScale + time;
    float caustic = sin(causticUV.x) * cos(causticUV.y) * causticIntensity;

    // Shimmering effect parameters
    float shimmerScale = 50.0;
    float shimmerIntensity = 0.1;

    // Calculate the shimmering effect
    vec2 shimmerUV = uv * shimmerScale + time;
    float shimmer = sin(shimmerUV.x) * cos(shimmerUV.y) * shimmerIntensity;

    // Combine caustic and shimmering effects
    vec3 color = vec3(0.0, 0.3, 0.5) + caustic + shimmer;

    // Clamp the color to the valid range
    color = clamp(color, 0.0, 1.0);

    // Output the final color
    fragColor = vec4(color, 1.0);
}