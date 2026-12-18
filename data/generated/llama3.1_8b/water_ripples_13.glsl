void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time-based animation
    float t = iTime * 0.1;

    // Caustics simulation
    float caustic = sin((uv.x + t) * 10.0) * sin((uv.y + t) * 10.0);

    // Shimmering effect
    float shimmer = sin((uv.x + t) * 20.0) * sin((uv.y + t) * 20.0);

    // Combine caustics and shimmering
    float pool = caustic + shimmer;

    // Color the pool surface
    vec3 col = vec3(pool * 0.5 + 0.5, pool * 0.5 + 0.5, pool * 0.5 + 0.5);

    // Output the final color
    fragColor = vec4(col, 1.0);
}