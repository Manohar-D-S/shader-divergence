void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Input parameters
    vec2 iResolution = vec2(800.0, 600.0); // Resolution of the output image
    float iTime = iGlobalTime; // Time in seconds since the start of the shader

    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Polar coordinates
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float radius = length(uv - 0.5);

    // Twist factor
    float twist = sin(iTime * 2.0 + angle * 10.0) * 0.5 + 0.5;

    // New polar coordinates
    float newAngle = angle + twist * 2.0 * PI;
    float newRadius = radius;

    // Convert back to Cartesian coordinates
    vec2 newUv = vec2(
        cos(newAngle) * newRadius + 0.5,
        sin(newAngle) * newRadius + 0.5
    );

    // Sample the texture
    vec4 color = texture(iChannel0, newUv);

    // Output the final color
    fragColor = color;
}