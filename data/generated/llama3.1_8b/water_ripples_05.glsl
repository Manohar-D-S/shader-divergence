void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;

    // Time
    float t = iTime;

    // Caustic parameters
    float causticScale = 0.1;
    float causticSpeed = 0.5;

    // Calculate caustic pattern
    float caustic = sin((uv.x + t * causticSpeed) * 10.0) * sin((uv.y + t * causticSpeed) * 10.0);

    // Calculate pool surface normal
    vec3 normal = vec3(
        sin((uv.x + t * 0.1) * 10.0),
        sin((uv.y + t * 0.1) * 10.0),
        0.0
    );

    // Calculate pool surface color
    vec3 color = vec3(
        0.2 + 0.8 * normal.x,
        0.2 + 0.8 * normal.y,
        0.2 + 0.8 * normal.z
    );

    // Add caustic effect
    color += caustic * 0.5;

    // Output color
    fragColor = vec4(color, 1.0);
}