void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Polar coordinates
    float angle = atan(uv.y - 0.5, uv.x - 0.5);
    float radius = length(uv - vec2(0.5, 0.5));

    // Twist factor
    float twist = sin(angle * 10.0 + iTime * 2.0) * 0.1;

    // New polar coordinates with twist
    float newAngle = angle + twist;
    vec2 newPolar = vec2(newAngle, radius);

    // Convert back to Cartesian coordinates
    vec2 newUv = vec2(
        cos(newPolar.x) * newPolar.y + 0.5,
        sin(newPolar.x) * newPolar.y + 0.5
    );

    // Color based on distance from center
    float dist = length(newUv - vec2(0.5, 0.5));
    vec3 color = vec3(1.0 - dist * 2.0);

    // Output the color
    fragColor = vec4(color, 1.0);
}